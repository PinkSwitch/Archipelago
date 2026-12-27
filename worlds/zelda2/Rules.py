from rule_builder.rules import HasAll, HasAny, Has, CanReachLocation, HasGroupUnique, OptionFilter
from rule_builder.field_resolvers import FromOption
from .Options import CandleLogic


long_caves = Has("Candle", options=[OptionFilter(CandleLogic, CandleLogic.option_long, operator="ge")], filtered_resolution=True)
short_caves = Has("Candle", options=[OptionFilter(CandleLogic, CandleLogic.option_all, operator="eq")], filtered_resolution=True)

can_jump = HasAny("Progressive Jump Spell", "Jump Spell")
can_fly = Has("Progressive Jump Spell", 2) | Has("Fairy Spell")
