module sudo_tlt::tlt {
    use std::option;

    use sui::transfer;
    use sui::coin;
    use sui::tx_context::{Self, TxContext};

    struct TLT has drop {}

    fun init(witness: TLT, ctx: &mut TxContext) {
        let (treasury, metadata) = coin::create_currency(
            witness,
            8,
            b"TLT",
            b"Wrapped token for ISHARES 20+ YEAR TREASURY BOND ETF",
            b"Sudo Virtual Coin for TLT (ISHARES 20+ YEAR TREASURY BOND ETF)",
            option::none(),
            ctx,
        );
        transfer::public_freeze_object(metadata);
        // This is a virtual token, without treasury.
        transfer::public_freeze_object(treasury);
    }
}