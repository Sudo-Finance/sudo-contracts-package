module sudo_trump::trump {
    use std::option;

    use sui::transfer;
    use sui::coin;
    use sui::tx_context::{ TxContext };

    struct TRUMP has drop {}

    fun init(witness: TRUMP, ctx: &mut TxContext) {
        let (treasury, metadata) = coin::create_currency(
            witness,
            6,
            b"TRUMP",
            b"Wrapped Coin for Trump",
            b"Sudo Wrapped Coin for Official Trump",
            option::none(),
            ctx,
        );
        transfer::public_freeze_object(metadata);
        // This is a virtual token, without treasury.
        transfer::public_freeze_object(treasury);
    }
}
