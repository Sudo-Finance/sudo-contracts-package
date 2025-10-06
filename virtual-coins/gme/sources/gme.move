module sudo_gamestop::gme {
    use std::option;

    use sui::transfer;
    use sui::coin;
    use sui::tx_context::{TxContext};

    struct GME has drop {}

    fun init(witness: GME, ctx: &mut TxContext) {
        let (treasury, metadata) = coin::create_currency(
            witness,
            8,
            b"GME",
            b"Wrapped Coin for Gamestop Inc.",
            b"Sudo Wrapped Coin for Gamestop",
            option::none(),
            ctx,
        );
        transfer::public_freeze_object(metadata);
        // This is a virtual token, without treasury.
        transfer::public_freeze_object(treasury);
    }
}