namespace SDKAdapters.DotNet {
  public interface IPaymentAdapter {
    Task<bool> SendAsync(string txnId, long amount, string currency);
  }
}
