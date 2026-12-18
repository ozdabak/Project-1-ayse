"""Reusable functions for the Berlin Airbnb project.

Used from the notebooks in `notebooks/`:

    import sys
    sys.path.append("..")
    from src.functions import *
"""


def clean_price(df, column="price"):
    """Turn the price column from text (for example "$1,234.00") into a float.

    Steps, in the order used in notebook 02: remove the "$" sign, strip spaces
    at both ends, remove the thousands separator ",", then convert to float.
    Missing prices stay NaN (they become NULL in SQL). They are not replaced
    with 0, because a 0 would pull every average down.

    Parameters
    ----------
    df : pandas.DataFrame
        Table with a text price column. Use the raw column: running this on an
        already cleaned (float) column raises an error, because `.str` only
        works on text.
    column : str, default "price"
        Name of the price column.

    Returns
    -------
    pandas.DataFrame
        The same DataFrame, with the price column as float.
    """
    df[column] = df[column].str.replace("$", "", regex=False)
    df[column] = df[column].str.lstrip().str.rstrip()
    df[column] = df[column].str.replace(",", "", regex=False)
    df[column] = df[column].astype(float)
    return df
