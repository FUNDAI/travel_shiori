function App() {
  return (
    <main
      style={{
        minHeight: '100svh',
        display: 'grid',
        placeItems: 'center',
        padding: 'var(--space-page-margin)',
        backgroundColor: 'var(--color-surface)',
        color: 'var(--color-on-surface)',
      }}
    >
      <h1
        style={{
          fontFamily: 'var(--font-serif-stamp)',
          fontSize: 'var(--text-display-card-size)',
          fontWeight: 'var(--text-display-card-weight)',
          lineHeight: 'var(--text-display-card-line-height)',
        }}
      >
        旅のしおり
      </h1>
    </main>
  )
}

export default App
