import { useMemo } from 'react';
import { useBackend } from 'tgui/backend';
import { Window } from 'tgui/layouts';
import { Box, Section, Stack } from 'tgui-core/components';
import type { ExaminePanelData } from './data';

export const ExaminePanel = () => {
  const { data } = useBackend<ExaminePanelData>();
  const { character_name, headshot, flavor_text, ooc_notes, ooc_extra_link } =
    data;
  const flavorHTML = useMemo(
    () => ({ __html: `<span className='Chat'>${flavor_text}</span>` }),
    [flavor_text],
  );
  const oocHTML = useMemo(
    () => ({ __html: `<span className='Chat'>${ooc_notes}</span>` }),
    [ooc_notes],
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
                  {ooc_extra_link && (
                    <Box mt={1} textAlign="center">
                      <OocExtra src={ooc_extra_link} />
                    </Box>
                  )}
                </Section>
              </Stack.Item>
            </Stack>
          </Stack.Item>
          <Stack.Item grow>
            <Section scrollable fill preserveWhitespace title="Flavor Text">
              {/* biome-ignore lint/security/noDangerouslySetInnerHtml: encoded in DM */}
              <Box dangerouslySetInnerHTML={flavorHTML} />
            </Section>
          </Stack.Item>
        </Stack>
      </Window.Content>
    </Window>
  );
};

const OocExtra = ({ src }: { src: string }) => {
  const style = { maxWidth: '100%' };
  if (src.endsWith('.mp3')) {
    return <audio controls src={src} style={style} />;
  }
  if (src.endsWith('.mp4')) {
    return <video controls src={src} width={288} height={288} style={style} />;
  }
  return <img alt="OOC Extra" src={src} style={style} />;
};
