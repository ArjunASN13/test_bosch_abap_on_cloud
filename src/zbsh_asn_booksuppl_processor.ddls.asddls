@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking Supplement Projection Entity'
@Metadata.ignorePropagatedAnnotations: false
@Metadata.allowExtensions: true
define view entity ZBSH_ASN_BOOKSUPPL_PROCESSOR as projection on ZBSH_ASN_BOOKSUPPL
{
    key TravelId,
    key BookingId,
    key BookingSupplementId,
    SupplementId,
    Price,
    CurrencyCode,
    LastChangedAt,
    /* Associations */
    _Booking: redirected to parent ZBSH_ASN_BOOKING_PROCESSOR,
    _Product,
    _SupplementText,
    _Travel: redirected to ZBSH_ASN_TRAVEL_PROCESSOR
}
