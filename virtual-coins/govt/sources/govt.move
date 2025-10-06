module sudo_govt::govt {
    use std::option;

    use sui::transfer;
    use sui::coin;
    use sui::tx_context::{Self, TxContext};

    struct GOVT has drop {}

    fun init(witness: GOVT, ctx: &mut TxContext) {
        let (treasury, metadata) = coin::create_currency(
            witness,
            8,
            b"GOVT",
            b"Wrapped token for ISHARES US TREASURY BOND ETF",
            b"Sudo Virtual Coin for ISHARES US TREASURY BOND ETF",
            option::none(),
            ctx,
        );
        transfer::public_freeze_object(metadata);
        // This is a virtual token, without treasury.
        transfer::public_freeze_object(treasury);
    }
}