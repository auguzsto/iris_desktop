class IrisResult<S, R> {
  final S status;
  final R content;

  const IrisResult(this.status, this.content);

  factory IrisResult.response(S status, R content) => IrisResult(status, content);
  
}