module sudo_amc::amc {
    use std::option;

    use sui::transfer;
    use sui::coin;
    use sui::tx_context::{TxContext};

    struct AMC has drop {}

    fun init(witness: AMC, ctx: &mut TxContext) {
        let (treasury, metadata) = coin::create_currency(
            witness,
            8,
            b"AMC",
            b"Wrapped Coin for AMC Inc.",
            b"Sudo Wrapped Coin for AMC",
            option::none(),
            ctx,
        );
        transfer::public_freeze_object(metadata);
        // This is a virtual token, without treasury.
        transfer::public_freeze_object(treasury);
    }
}