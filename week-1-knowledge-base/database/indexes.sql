
-- =====================================================
-- Database Indexes
-- =====================================================

-- Improve lookups and joins involving document categories.
CREATE INDEX idx_documents_category_id
ON documents(category_id);
