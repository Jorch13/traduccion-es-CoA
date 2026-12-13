import json
import re
import shutil
from datetime import datetime
from pathlib import Path

CACHE_PATH = Path(r"C:\Games\Traduccion COA\data\cache_traduccion_es.json")

# Términos/patrones típicos detectados en la auditoría que conviene evitar si hay mejor opción
ENGLISH_LEAKS = [
    r"\bthe\b", r"\band\b", r"\bwith\b", r"\bfrom\b", r"\bto\b",
    r"\bquest\b", r"\bshrine\b", r"\bplague\b", r"\bminer\b", r"\bboar\b",
    r"\bkill\b", r"\bbring\b", r"\bfind\b", r"\btake\b", r"\breturn\b"
]


def normalize_key(text: str) -> str:
    # Unifica apóstrofes escapados y espacios múltiples para detectar duplicados reales
    s = text.replace(r"\'", "'").replace('\\"', '"')
    s = re.sub(r"\s+", " ", s).strip()
    return s


def clean_translation(text: str) -> str:
    s = text.replace(r"\'", "'").replace('\\"', '"')
    # Quita barras invertidas sueltas delante de comillas o letras si no son escapes de WoW
    s = re.sub(r"\\(?=[A-Za-zÁÉÍÓÚÜÑáéíóúüñ¿¡])", "", s)
    # Normaliza saltos de línea raros y dobles espacios sin romper tokens como $B, $N, $c, $g ...:...;
    s = re.sub(r"[ \t]{2,}", " ", s)
    return s.strip()


def score_translation(orig: str, trans: str) -> int:
    if not trans or not trans.strip():
        return -999

    score = 100
    t = trans.strip()

    # Si quedó idéntica al original en textos largos, penalización fuerte
    if len(orig) > 12 and t.lower() == orig.strip().lower():
        score -= 80

    # Penalizar escapes residuales o dobles espacios
    if r"\'" in t or "  " in t:
        score -= 25

    # Penalizar palabras sueltas en inglés si el original tiene más de 4 palabras
    if len(orig.split()) > 4:
        for pat in ENGLISH_LEAKS:
            if re.search(pat, t, flags=re.IGNORECASE):
                score -= 12

    # Bonificar signos de apertura españoles y tildes/eñes (indica traducción más natural)
    if re.search(r"[¿¡ñÑáéíóúÁÉÍÓÚ]", t):
        score += 10

    return score


def main():
    if not CACHE_PATH.exists():
        raise FileNotFoundError(f"No se encontró el archivo: {CACHE_PATH}")

    # 1. Copia de seguridad obligatoria antes de tocar nada
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    backup_path = CACHE_PATH.with_name(f"{CACHE_PATH.stem}_backup_{timestamp}{CACHE_PATH.suffix}")
    shutil.copy2(CACHE_PATH, backup_path)
    print(f"Backup creado en: {backup_path}")

    with CACHE_PATH.open("r", encoding="utf-8") as f:
        data = json.load(f)

    if not isinstance(data, dict):
        raise ValueError("El JSON de caché debe ser un objeto clave -> traducción.")

    # 2. Agrupar por clave normalizada y elegir la mejor traducción
    grouped: dict[str, list[tuple[str, str]]] = {}
    for raw_key, raw_val in data.items():
        if not isinstance(raw_val, str):
            continue
        norm_k = normalize_key(raw_key)
        grouped.setdefault(norm_k, []).append((raw_key, raw_val))

    cleaned_cache: dict[str, str] = {}
    needs_retranslate: dict[str, str] = {}
    merged_groups = 0

    for norm_k, items in grouped.items():
        if len(items) > 1:
            merged_groups += 1

        # Elegimos la clave más limpia (preferiblemente sin \')
        best_key = sorted(
            [k for k, _ in items],
            key=lambda k: (r"\'" in k, len(k))
        )[0]

        # Evaluamos y limpiamos cada traducción candidata
        candidates = []
        for _, val in items:
            c_val = clean_translation(val)
            candidates.append((score_translation(norm_k, c_val), len(c_val), c_val))

        candidates.sort(key=lambda x: (x[0], x[1]), reverse=True)
        best_trans = candidates[0][2]
        best_score = candidates[0][0]

        cleaned_cache[best_key] = best_trans

        # Detectar si sigue pareciendo sin traducir o con problemas graves
        has_cjk = bool(re.search(r"[\u4e00-\u9fff\u3040-\u30ff\uac00-\ud7af]", best_trans))
        is_identical = (len(norm_k) > 15 and best_trans.lower() == norm_k.lower())
        if has_cjk or is_identical or best_score < 45:
            needs_retranslate[best_key] = best_trans

    # 3. Guardar caché limpia
    with CACHE_PATH.open("w", encoding="utf-8") as f:
        json.dump(cleaned_cache, f, ensure_ascii=False, indent=2)

    # 4. Exportar cola de pendientes críticos para retraducir en lote
    pending_path = CACHE_PATH.with_name("pendientes_retraducir.json")
    with pending_path.open("w", encoding="utf-8") as f:
        json.dump(needs_retranslate, f, ensure_ascii=False, indent=2)

    print(f"Entradas iniciales: {len(data)}")
    print(f"Grupos fusionados: {merged_groups}")
    print(f"Entradas finales en caché: {len(cleaned_cache)}")
    print(f"Marcadas para retraducir ({pending_path.name}): {len(needs_retranslate)}")


if __name__ == "__main__":
    main()