*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Abrir navegador e acessar site do organo
    Open Browser    url=http://localhost:3000/    browser=Chrome

Preencher os campos do formulário
    Input Text        locator=id:form-nome         text=Gustavo
    Input Text        locator=id:form-cargo        text=Desenvolvedor
    Input Text        locator=id:form-imagem       text=https://picsum.photos/200/300
    Click Element     locator=class:lista-suspensa
    Click Element    locator=//option[contains(., 'Programação')]
    Click Element    locator=id:form-botao
    Element Should Be Visible    locator=class:colaborador