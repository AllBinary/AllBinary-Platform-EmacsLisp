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
;;;; package taghelpers

(defclass InventoryHelper (TagHelper)
  ((f_logUtil :initform nil)
   (f_basicItemData :initform nil)
   (f_weblisketSession :initform nil)
   (f_response :initform nil)
   (f_request :initform nil)
   (f_streetAddress :initform nil)
   (f_id :initform nil)
   (f_searchRequest :initform nil)))

    
(defun InventoryHelper.jnew_2 (l_propertiesHashMap l_pageContext)
  (let ((this (make-instance 'InventoryHelper)))
    (InventoryHelper.jinit_2 this l_propertiesHashMap l_pageContext)
    this))

(defun InventoryHelper.jinit_2 (this l_propertiesHashMap l_pageContext)
  (JR.superInit "TagHelper" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0))
    
    
    
    
    
    
  (let (l_storeName l_xslFile l_storeFrontInterface l_contentType l_searchParams)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_response) (jm_getResponse_0 l_pageContext))
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 l_pageContext))
        (setf l_storeName (jm_get_1 l_propertiesHashMap (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)))
        (setf l_xslFile (jm_get_1 l_propertiesHashMap (slot-value (TransformInfoData.jm_getInstance_0) 'f_TEMPLATEFILENAME)))
        (if (not (null l_storeName))
            (progn
            (setf l_storeFrontInterface (StoreFrontFactory.jm_getInstance_1 l_storeName))
            (setf l_contentType (jm_get_1 (AcceptableResponseGenerator.jm_getInstance_0) (JR.lexicalField this 'f_request)))
            (setf l_searchParams (SearchParams.jnew_1 (JR.lexicalField this 'f_request)))
            (setf (JR.lexicalField this 'f_searchRequest) (SearchRequest.jnew_6 l_storeFrontInterface l_searchParams l_xslFile l_contentType l_propertiesHashMap l_pageContext))))
        (jm_getFormData_0 this)))
  this)

    
(unless (fboundp 'jm_getFormData_0) (cl-defgeneric jm_getFormData_0 (this)))
(cl-defmethod jm_getFormData_0 ((this InventoryHelper))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) (jm_getParameter_1 (JR.lexicalField this 'f_request) (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID))))))

    
(unless (fboundp 'jm_viewSummary_0) (cl-defgeneric jm_viewSummary_0 (this)))
(cl-defmethod jm_viewSummary_0 ((this InventoryHelper))
  (let (l_inventoryViewSearchInterface l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_inventoryViewSearchInterface (InventoryViewFactory.jm_getInstance_1 (JR.lexicalField this 'f_searchRequest)))
            (setf l_result (jm_getProduct_1 l_inventoryViewSearchInterface (JR.lexicalField this 'f_id)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Successfull Inventory View Summary" this "viewSummary()")))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to View Summary")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "viewSummary()" l_e)))
            (cl-return-from jreturn (JR.concat (JR.concat (JR.concat (JR.concat l_error "<br>") "Exception: ") (JR.str l_e)) "<br>")))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_search_0) (cl-defgeneric jm_search_0 (this)))
(cl-defmethod jm_search_0 ((this InventoryHelper))
  (let (l_stringUtil l_keywords l_inventoryViewSearchInterface l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringUtil (StringUtil.jm_getInstance_0))
            (setf l_keywords (jm_get_1 (jm_get_0 (jm_getParams_0 (JR.lexicalField this 'f_searchRequest))) (slot-value (JR.lexicalField this 'f_basicItemData) 'f_KEYWORDS)))
            (if (or (null l_keywords) (= (JR.compareTo l_keywords (slot-value l_stringUtil 'f_EMPTY_STRING)) 0))
                (progn
                (cl-return-from jreturn "Please enter a keyword in the search field above the Search button.")))
            (setf l_inventoryViewSearchInterface (InventoryViewFactory.jm_getInstance_1 (JR.lexicalField this 'f_searchRequest)))
            (setf l_result (jm_searchSingleDynamicPage_0 l_inventoryViewSearchInterface))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Successful Inventory Dynamic Search" this "searchSingleDynamicPage()")))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to search Inventory by keyword")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "searchSingleDynamicPage()" l_e)))
            (cl-return-from jreturn (JR.concat (JR.concat (JR.concat (JR.concat l_error "<br>") "Exception: ") (JR.str l_e)) "<br>")))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "InventoryHelper" "TagHelper")


(JR.classPackage "InventoryHelper" "taghelpers")

