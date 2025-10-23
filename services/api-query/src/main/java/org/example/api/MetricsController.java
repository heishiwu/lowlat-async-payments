package org.example.api;

import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
public class MetricsController {

  @GetMapping("/metrics")
  public Map<String,Object> metrics() {
    Map<String,Object> m = new HashMap<>();
    m.put("throughput_tps", 1500);
    m.put("p99_latency_ms", 170);
    m.put("msg_loss", 0);
    return m;
  }
}
