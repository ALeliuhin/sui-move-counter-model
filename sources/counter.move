module counter::counter;

use sui::clock::Clock;
use sui::event;

// Error codes used for assertions
const E_NOT_OWNER: u64 = 0;
const E_OVERFLOW: u64 = 1;

/// Counter object
public struct Counter has key {
    id: UID,
    owner: address,
    value: u64,
    created_at: u64,
}

/// Event emitted when a counter is created
public struct CounterCreated has copy, drop {
    counter_id: ID,
    owner: address,
    created_at: u64,
}

/// Event emitted when a counter is incremented
public struct CounterIncremented has copy, drop {
    counter_id: ID,
    new_value: u64,
}

/// Creates a new Counter object owned by the caller
public fun create_counter(clock: &Clock, ctx: &mut TxContext) {
    let timestamp = sui::clock::timestamp_ms(clock);
    let owner = sui::tx_context::sender(ctx);
    
    let counter = Counter {
        id: sui::object::new(ctx),
        owner,
        value: 0,
        created_at: timestamp,
    };
    
    let counter_id = sui::object::id(&counter);
    
    // Transfer the counter to the caller
    sui::transfer::transfer(counter, owner);
    
    event::emit(CounterCreated {
        counter_id,
        owner,
        created_at: timestamp,
    });
}

/// Increases the counter value by 1
/// Requires the caller to own the counter object
public fun increment(counter: &mut Counter, ctx: &TxContext) {
    let sender = sui::tx_context::sender(ctx);
    assert!(counter.owner == sender, E_NOT_OWNER);
    
    // Check for overflow
    assert!(counter.value < 18446744073709551615u64, E_OVERFLOW);
    
    counter.value = counter.value + 1;
    
    event::emit(CounterIncremented {
        counter_id: sui::object::id(counter),
        new_value: counter.value,
    });
}

/// Returns the current counter
public fun get_value(counter: &Counter): u64 {
    counter.value
}

/// Returns the owner address
public fun get_owner(counter: &Counter): address {
    counter.owner
}

/// Returns the creation as timestamp
public fun get_created_at(counter: &Counter): u64 {
    counter.created_at
}
