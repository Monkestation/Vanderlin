import { useMemo } from 'react';
import { useBackend } from 'tgui/backend';
import { Window } from 'tgui/layouts';
import { Box, Section, Stack } from 'tgui-core/components';
import type { ExaminePanelData } from './data';

export const ExaminePanel = () => {
  const { data } = useBackend<ExaminePanelData>();
  const { character_name, headshot, flavor_text, ooc_notes, ooc_extra } = data;
  const flavorHTML = useMemo(
    () => ({ __html: `<span className='Chat'>${flavor_text}</span>` }),
    [flavor_text],
  );
  const oocHTML = useMemo(
    () => ({ __html: `<span className='Chat'>${ooc_notes}</span>` }),
    [ooc_notes],
  );
  const extraHTML = useMemo(
    () => ({ __html: ooc_extra }),
    [ooc_extra],
  );

  return (
    <Window title={character_name} width={900} height={650}>
      <Window.Content>
        <Stack fill>
          <Stack.Item width="300px">
            <Stack vertical fill>
              {headshot && (
                <Stack.Item
                  width="300px"
                  height="300px"
                  style={{
                    alignItems: 'center',
                    display: 'flex',
                    justifyContent: 'center',
                  }}
                >
                  <img
                    src={headshot}
                    style={{
                      maxWidth: '350px',
                      maxHeight: '350px',
                      objectFit: 'contain',
                    }}
                  />
                </Stack.Item>
              )}
              <Stack.Item grow>
                <Section scrollable fill title="OOC Notes" preserveWhitespace>
                  {/* biome-ignore lint/security/noDangerouslySetInnerHtml: encoded in DM */}
                  <Box dangerouslySetInnerHTML={oocHTML} />
                </Section>
              </Stack.Item>
            </Stack>
          </Stack.Item>
          <Stack.Item grow>
            <Section scrollable fill preserveWhitespace title="Flavor Text">
              {/* biome-ignore lint/security/noDangerouslySetInnerHtml: encoded in DM */}
              <Box dangerouslySetInnerHTML={flavorHTML} />
              {ooc_extra && (
                <Box mt={1} textAlign="center">
                  {/* biome-ignore lint/security/noDangerouslySetInnerHtml: encoded in DM */}
                  <Box dangerouslySetInnerHTML={extraHTML} />
                </Box>
              )}
            </Section>
          </Stack.Item>
        </Stack>
      </Window.Content>
    </Window>
  );
};
