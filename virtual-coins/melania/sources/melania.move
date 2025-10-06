module sudo_melania::melania {
    use std::option;

    use sui::transfer;
    use sui::coin;
    use sui::tx_context::{ TxContext };

    struct MELANIA has drop {}

    fun init(witness: MELANIA, ctx: &mut TxContext) {
        let (treasury, metadata) = coin::create_currency(
            witness,
            6,
            b"MELANIA",
            b"Wrapped Coin for Melania",
            b"Sudo Wrapped Coin for Official Melania",
            option::none(),
            ctx,
        );
        transfer::public_freeze_object(metadata);
        // This is a virtual token, without treasury.
        transfer::public_freeze_object(treasury);
    }
}
