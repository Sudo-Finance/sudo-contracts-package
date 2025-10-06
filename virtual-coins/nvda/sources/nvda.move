module sudo_nvda::nvda {
    use std::option;

    use sui::transfer;
    use sui::coin;
    use sui::tx_context::{Self, TxContext};

    struct NVDA has drop {}

    fun init(witness: NVDA, ctx: &mut TxContext) {
        let (treasury, metadata) = coin::create_currency(
            witness,
            8,
            b"NVDA",
            b"Wrapped token for NVIDIA Corp",
            b"Sudo Virtual Coin for NVIDIA Corp",
            option::none(),
            ctx,
        );
        transfer::public_freeze_object(metadata);
        // This is a virtual token, without treasury.
        transfer::public_freeze_object(treasury);
    }
}