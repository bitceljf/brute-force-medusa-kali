# Guia Rápido: Configurando a Rede Host-Only no VirtualBox

1. No VirtualBox, acesse **Arquivo → Ferramentas → Gerenciador de Redes de Host** e crie (ou confirme) uma rede `vboxnet0` (ex.: `192.168.56.1/24`) com servidor DHCP habilitado.
2. Nas configurações de **Rede** da VM **Kali Linux**:
   - **Adaptador 1:** Conectado a **Placa em modo exclusivo de hospedeiro (Host-Only)** → `vboxnet0`.
3. Nas configurações de **Rede** da VM **Metasploitable 2**:
   - **Adaptador 1:** Conectado a **Placa em modo exclusivo de hospedeiro (Host-Only)** → `vboxnet0`.
4. Inicie ambas as VMs e verifique o IP de cada uma com:
   ```bash
   ip a
   ```
5. No Kali Linux, teste a conectividade com:
   ```bash
   ping -c 3 <IP_DO_METASPLOITABLE>
   ```
