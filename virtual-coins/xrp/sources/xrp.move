module sudo_xrp::xrp {
    use std::option;

    use sui::transfer;
    use sui::coin;
    use sui::tx_context::{TxContext};

    struct XRP has drop {}

    fun init(witness: XRP, ctx: &mut TxContext) {
        let (treasury, metadata) = coin::create_currency(
            witness,
            6,
            b"XRP",
            b"Wrapped Coin for Ripple",
            b"Sudo Wrapped Coin for Ripple",
            option::none(),
            ctx,
        );
        transfer::public_freeze_object(metadata);
        // This is a virtual token, without treasury.
        transfer::public_freeze_object(treasury);
    }
}