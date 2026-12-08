;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package views.generic.inventory

(defclass InventorySearchUtil (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_commonPhoneStrings :initform nil)
   (f_basicItemData :initform nil)))

(defvar InventorySearchUtil.jcell_instance :jnone)
(defun InventorySearchUtil.jstatic_instance ()
  (when (eq InventorySearchUtil.jcell_instance :jnone) (setq InventorySearchUtil.jcell_instance nil) (setq InventorySearchUtil.jcell_instance (InventorySearchUtil.jnew_0)))
  InventorySearchUtil.jcell_instance)
(defun InventorySearchUtil.jset_instance (value) (setq InventorySearchUtil.jcell_instance value))
(gv-define-simple-setter InventorySearchUtil.jstatic_instance InventorySearchUtil.jset_instance)

(defun InventorySearchUtil.jnew_0 ()
  (let ((this (make-instance 'InventorySearchUtil)))
    (InventorySearchUtil.jinit_0 this)
    this))

(defun InventorySearchUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_commonPhoneStrings) (CommonPhoneStrings.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0))
  this)

    
(defun InventorySearchUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InventorySearchUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getBasicItemIdColumn_1) (cl-defgeneric jm_getBasicItemIdColumn_1 (this p1)))
(cl-defmethod jm_getBasicItemIdColumn_1 ((this InventorySearchUtil) l_searchRequest)
  (let (l_inventoryEntityInterface l_storeFrontInterface l_inventorySearchUtil l_column l_subStoreVector l_size l_subStore l_substoreIdColumn l_index)
    (cl-block jreturn
        (setf l_inventoryEntityInterface (jm_getInventoryEntityInstance_0 (InventoryEntityFactory.jm_getInstance_0)))
        (setf l_storeFrontInterface (jm_getStoreFront_0 l_searchRequest))
        (setf l_inventorySearchUtil (InventoryColumnUtil.jm_getInstance_0))
        (setf l_column (jm_getColumnWhereLike_3 l_inventorySearchUtil l_inventoryEntityInterface (jm_getCategoryPath_0 l_storeFrontInterface) (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRODUCTSEARCHLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Number Of Items Found: " (JR.str (jm_size_0 l_column))) this "search")))
        (setf l_subStoreVector (jm_getSubStores_0 l_storeFrontInterface))
        (setf l_size (jm_size_0 l_subStoreVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_subStore (jm_get_1 l_subStoreVector l_index))
            (setf l_substoreIdColumn (jm_getColumnWhereLike_3 l_inventorySearchUtil l_inventoryEntityInterface l_subStore (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID)))
            (jm_addAllList_1 l_column l_substoreIdColumn))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRODUCTSEARCHLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Number Of Items Found Including SubStores: " (JR.str (jm_size_0 l_column))) this "search")))
        (cl-return-from jreturn l_column))))

    
(unless (fboundp 'jm_getNoResults_2) (cl-defgeneric jm_getNoResults_2 (this p1 p2)))
(cl-defmethod jm_getNoResults_2 ((this InventorySearchUtil) l_viewDocumentInterface l_inventoryNode)
  (let (l_success)
    (cl-block jreturn
        (jm_appendChild_1 l_inventoryNode (ModDomHelper.jm_createNameValueNodes_3 (jm_getDoc_0 l_viewDocumentInterface) (SearchData.jstatic_TOTAL_NUMBER_PAGES) (slot-value (JR.lexicalField this 'f_commonPhoneStrings) 'f_ZERO)))
        (jm_appendChild_1 l_inventoryNode (ModDomHelper.jm_createNameValueNodes_3 (jm_getDoc_0 l_viewDocumentInterface) (SearchData.jstatic_TOTAL_NUMBER_ITEMS) (slot-value (JR.lexicalField this 'f_commonPhoneStrings) 'f_ZERO)))
        (setf l_success (XmlDocumentHelper.jm_toString_1 (jm_getDoc_0 l_viewDocumentInterface)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRODUCTSEARCHLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "No Results Xml: " l_success) this "search")))
        (cl-return-from jreturn l_success))))

    
(unless (fboundp 'jm_search_3) (cl-defgeneric jm_search_3 (this p1 p2 p3)))
(cl-defmethod jm_search_3 ((this InventorySearchUtil) l_abeClientInformation l_searchRequest l_column)
  (let (l_inventoryEntityInterface l_searchParams l_startPage l_endPage l_pageLength l_savedPagesInRange l_columnValueHashMap l_keyword l_stringBuffer l_MAXPAGES l_productListingPages l_documents l_inventoryNodes l_lastPage l_numberOfResultsOnCurrentPage l_numberOfResults l_viewDocumentInterface l_inventoryNode l_currentPage l_size l_product l_itemInterface l_keywords l_itemNode l_index l_tempDocument l_pageIndex l_success l_result)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_inventoryEntityInterface (jm_getInventoryEntityInstance_0 (InventoryEntityFactory.jm_getInstance_0)))
            (setf l_searchParams (jm_getParams_0 l_searchRequest))
            (setf l_startPage (jm_intValue_0 (jm_getStartPageInt_0 l_searchParams)))
            (setf l_endPage (jm_intValue_0 (jm_getEndPageInt_0 l_searchParams)))
            (setf l_pageLength (jm_intValue_0 (jm_getLengthInt_0 l_searchParams)))
            (setf l_savedPagesInRange 0)
            (setf l_columnValueHashMap (jm_get_0 l_searchParams))
            (setf l_keyword (jm_all_1 (Replace.jnew_2 "-" (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)) (jm_get_1 l_columnValueHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_KEYWORDS))))
            (if (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_keyword)
                (progn
                (cl-return-from jreturn nil)))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (if (>= l_startPage 0)
                (progn
                (if (= l_pageLength 0)
                    (progn
                    (setf l_pageLength (SearchData.jstatic_DEFAULT_PAGE_LENGTH))))
                (setf l_MAXPAGES 100)
                (setf l_productListingPages (JR.newArray nil l_MAXPAGES))
                (setf l_documents (JR.newArray nil l_MAXPAGES))
                (setf l_inventoryNodes (JR.newArray nil l_MAXPAGES))
                (setf l_keyword (JR.toUpperCase l_keyword))
                (setf l_lastPage (JR.i32 (- 1)))
                (setf l_numberOfResultsOnCurrentPage 0)
                (setf l_numberOfResults 0)
                (setf l_viewDocumentInterface (TransformStoreDocumentFactory.jm_getInstance_1 l_searchRequest))
                (setf l_inventoryNode (jm_createElement_1 (jm_getDoc_0 l_viewDocumentInterface) (InventoryData.jstatic_INVENTORY)))
                (jm_appendChild_1 (jm_getBaseNode_0 l_viewDocumentInterface) l_inventoryNode)
                (jm_appendChild_1 l_inventoryNode (ModDomHelper.jm_createNameValueNodes_3 (jm_getDoc_0 l_viewDocumentInterface) (SearchData.jstatic_PAGE) (jm_toString_0 l_startPage)))
                (if (not (null (jm_getFileBaseName_0 l_searchRequest)))
                    (progn
                    (jm_appendChild_1 l_inventoryNode (jm_getFileBaseNameNode_1 l_searchRequest (jm_getDoc_0 l_viewDocumentInterface)))))
                (setf l_currentPage (JR.i32 (- 1)))
                (setf l_size (jm_size_0 l_column))
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index l_size)
                        (cl-block jcontinue
                    (setf l_product (JR.newString (jm_get_1 l_column l_index)))
                    (setf l_itemInterface (jm_getItem_1 l_inventoryEntityInterface l_product))
                    (setf l_keywords (jm_getKeywords_0 l_itemInterface))
                    (setf l_keywords (JR.toUpperCase l_keywords))
                    (if (/= (JR.indexOf l_keywords l_keyword) (JR.i32 (- 1)))
                        (progn
                        (if (and (>= (JR.i32 (+ l_currentPage 1)) l_startPage) (<= (JR.i32 (+ l_currentPage 1)) l_endPage))
                            (progn
                            (setf l_itemNode (jm_toXmlNode_1 (BasicItemView.jnew_2 l_itemInterface (BasicArrayListD.jnew_0)) (jm_getDoc_0 l_viewDocumentInterface)))
                            (jm_appendChild_1 l_itemNode (ModDomHelper.jm_createNameValueNodes_3 (jm_getDoc_0 l_viewDocumentInterface) (BasketData.jstatic_ITEMTOTALINBASKET) (slot-value (JR.lexicalField this 'f_commonPhoneStrings) 'f_ONE)))
                            (jm_appendChild_1 l_inventoryNode (jm_cloneNode_1 l_itemNode t))))
                        (setf l_currentPage (JR.i32 (- (JR.idiv (JR.i32 (+ l_numberOfResults 1)) l_pageLength) 1)))
                        (setf l_numberOfResultsOnCurrentPage (JR.i32 (+ l_numberOfResultsOnCurrentPage 1)))
                        (if (< l_lastPage l_currentPage)
                            (progn
                            (if (and (>= l_currentPage l_startPage) (<= l_currentPage l_endPage))
                                (progn
                                (jm_appendChild_1 l_inventoryNode (ModDomHelper.jm_createNameValueNodes_3 (jm_getDoc_0 l_viewDocumentInterface) (SearchData.jstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE) (jm_toString_0 l_numberOfResultsOnCurrentPage)))
                                (setf (aref l_documents l_currentPage) (jm_getDoc_0 l_viewDocumentInterface))
                                (setf (aref l_inventoryNodes l_currentPage) l_inventoryNode)
                                (setf l_savedPagesInRange (JR.i32 (+ l_savedPagesInRange 1)))
                                (setf l_viewDocumentInterface (TransformStoreDocumentFactory.jm_getInstance_1 l_searchRequest))
                                (setf l_inventoryNode (jm_createElement_1 (jm_getDoc_0 l_viewDocumentInterface) (InventoryData.jstatic_INVENTORY)))
                                (jm_appendChild_1 (jm_getBaseNode_0 l_viewDocumentInterface) l_inventoryNode)
                                (jm_appendChild_1 l_inventoryNode (ModDomHelper.jm_createNameValueNodes_3 (jm_getDoc_0 l_viewDocumentInterface) (SearchData.jstatic_PAGE) (jm_toString_0 (JR.i32 (+ l_currentPage 1)))))
                                (if (not (null (jm_getFileBaseName_0 l_searchRequest)))
                                    (progn
                                    (jm_appendChild_1 l_inventoryNode (jm_getFileBaseNameNode_1 l_searchRequest (jm_getDoc_0 l_viewDocumentInterface)))))))
                            (setf l_lastPage l_currentPage)
                            (setf l_numberOfResultsOnCurrentPage 0)))
                        (setf l_numberOfResults (JR.i32 (+ l_numberOfResults 1)))
                        (if (>= l_lastPage (JR.i32 (- l_MAXPAGES 1)))
                            (progn
                            (cl-return-from jbreak))))))
                        (setf l_index (JR.i32 (+ l_index 1))))))
                (if (and (> l_numberOfResultsOnCurrentPage 0) (and (>= (JR.i32 (+ l_currentPage 1)) l_startPage) (<= (JR.i32 (+ l_currentPage 1)) l_endPage)))
                    (progn
                    (jm_appendChild_1 l_inventoryNode (ModDomHelper.jm_createNameValueNodes_3 (jm_getDoc_0 l_viewDocumentInterface) (SearchData.jstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE) (jm_toString_0 (JR.i32 (- l_numberOfResultsOnCurrentPage 1)))))
                    (setf (aref l_documents (JR.i32 (+ l_lastPage 1))) (jm_getDoc_0 l_viewDocumentInterface))
                    (setf (aref l_inventoryNodes (JR.i32 (+ l_lastPage 1))) l_inventoryNode)
                    (setf l_savedPagesInRange (JR.i32 (+ l_savedPagesInRange 1)))))
                (if (> l_numberOfResultsOnCurrentPage 0)
                    (progn
                    (setf l_lastPage (JR.i32 (+ l_lastPage 1)))))
                (if (> l_endPage (JR.i32 (- l_MAXPAGES 1)))
                    (progn
                    (setf l_endPage (JR.i32 (- l_MAXPAGES 1)))))
                (progn
                    (setf l_index l_startPage)
                    (cl-block jbreak (while (<= l_index l_endPage)
                        (cl-block jcontinue
                    (if (<= l_index l_lastPage)
                        (progn
                        (setf l_tempDocument (aref l_documents l_index))
                        (jm_appendChild_1 (aref l_inventoryNodes l_index) (ModDomHelper.jm_createNameValueNodes_3 l_tempDocument (SearchData.jstatic_TOTAL_NUMBER_PAGES) (jm_toString_0 (JR.i32 (+ l_lastPage 1)))))
                        (jm_appendChild_1 (aref l_inventoryNodes l_index) (ModDomHelper.jm_createNameValueNodes_3 l_tempDocument (SearchData.jstatic_TOTAL_NUMBER_ITEMS) (jm_toString_0 l_numberOfResults)))
                        (progn
                            (setf l_pageIndex 0)
                            (cl-block jbreak (while (<= l_pageIndex l_lastPage)
                                (cl-block jcontinue
                            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                            (jm_append_1 l_stringBuffer (jm_getFileBaseName_0 l_searchRequest))
                            (if (> (jm_length_0 l_stringBuffer) 0)
                                (progn
                                (if (/= l_pageIndex 0)
                                    (progn
                                    (jm_append_1 l_stringBuffer (JR.str l_pageIndex))))
                                (jm_appendChild_1 (aref l_inventoryNodes l_index) (ModDomHelper.jm_createNameValueNodes_4 l_tempDocument (SearchData.jstatic_PAGE_INFO) (JR.str l_pageIndex) (jm_toString_0 l_stringBuffer))))
                                (progn
                                (jm_appendChild_1 (aref l_inventoryNodes l_index) (ModDomHelper.jm_createNameValueNodes_4 l_tempDocument (SearchData.jstatic_PAGE_INFO) (JR.str l_pageIndex) (SearchData.jstatic_SEARCH))))))
                                (setf l_pageIndex (JR.i32 (+ l_pageIndex 1))))))
                        (setf l_success (XmlDocumentHelper.jm_toString_1 l_tempDocument))
                        (setf (aref l_productListingPages l_index) (jm_translate_1 (StoreTransformer.jnew_2 l_abeClientInformation (TransformInfoHttpSearch.jnew_1 l_searchRequest)) l_success)))))
                        (setf l_index (JR.i32 (+ l_index 1))))))
                (if (= l_savedPagesInRange 0)
                    (progn
                    (setf l_result (jm_getNoResults_2 this l_viewDocumentInterface l_inventoryNode))
                    (setf (aref l_productListingPages 0) (jm_translate_1 (StoreTransformer.jnew_2 l_abeClientInformation (TransformInfoHttpSearch.jnew_1 l_searchRequest)) l_result))))
                (cl-return-from jreturn l_productListingPages))
                (progn
                (cl-return-from jreturn nil)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRODUCTSEARCHLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "search" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "InventorySearchUtil" "views.generic.inventory")

