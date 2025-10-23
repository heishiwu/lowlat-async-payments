package org.example.api;

import jakarta.validation.constraints.*;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
public class IngestController {

  public static record Txn(@NotBlank String txnId, @Positive long amount, @NotBlank String currency) {}

  @PostMapping("/ingest")
  public ResponseEntity<Map<String, Object>> ingest(@RequestBody Txn txn) {
    // NOTE: Placeholder: publish to Kafka/outbox, return 202
    Map<String, Object> res = new HashMap<>();
    res.put("accepted", true);
    res.put("txnId", txn.txnId());
    return ResponseEntity.accepted().body(res);
  }
}
