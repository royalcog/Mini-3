/// true if the period at _pos belongs to a title like "Mr." instead of ending a sentence
function scr_is_title_period(_text, _pos)
{
    var _i = floor(_pos);
    if (string_char_at(_text, _i) != ".") return false;

    // collect the letters right before the period
    var _word = "";
    _i--;
    while (_i > 0)
    {
        var _c = string_char_at(_text, _i);
        if (string_letters(_c) == "") break;
        _word = _c + _word;
        _i--;
    }

    // add more here (lowercase, no period)
    switch (string_lower(_word))
    {
        case "mr":
        case "mrs":
        case "ms":
        case "dr":
        case "st":
        case "jr":
        case "sr":
        case "prof":
            return true;
    }
    return false;
}