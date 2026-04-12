package tech.adriel.naissances.configurations;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.client.RestClient;
import org.springframework.web.client.support.RestClientAdapter;
import org.springframework.web.service.invoker.HttpServiceProxyFactory;
import tech.adriel.naissances.notifications.MailpitClient;


@Configuration
public class ApplicationConfigurations {

    String mailClientUrl = "https://mails.dev.chillo.fr";
    @Bean
    MailpitClient mailpitClient() {
        RestClient client = RestClient.create(mailClientUrl);
        HttpServiceProxyFactory httpServiceProxyFactory = HttpServiceProxyFactory
                .builderFor(RestClientAdapter.create(client))
                .build();
        return httpServiceProxyFactory.createClient(MailpitClient.class);
    }
}
