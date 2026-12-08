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
;;;; package admin.taghelpers

(defclass CategoryRequestHelper (ModifyTable)
  ((f_logUtil :initform nil)
   (f_pageContext :initform nil)
   (f_hashMap :initform nil)
   (f_request :initform nil)
   (f_categoryLoaderInterface :initform nil)
   (f_categoryInterface :initform nil)
   (f_childCategoryInterface :initform nil)
   (f_transformInfoInterface :initform nil)))

(defvar CategoryRequestHelper.jcell_categoryRequest :jnone)
(defun CategoryRequestHelper.jstatic_categoryRequest ()
  (when (eq CategoryRequestHelper.jcell_categoryRequest :jnone) (setq CategoryRequestHelper.jcell_categoryRequest nil) (setq CategoryRequestHelper.jcell_categoryRequest (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "<") (slot-value (CategoryData.jm_getInstance_0) 'f_REQUEST)) ">"))))
  CategoryRequestHelper.jcell_categoryRequest)
(defun CategoryRequestHelper.jset_categoryRequest (value) (setq CategoryRequestHelper.jcell_categoryRequest value))
(gv-define-simple-setter CategoryRequestHelper.jstatic_categoryRequest CategoryRequestHelper.jset_categoryRequest)

    
(defun CategoryRequestHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'CategoryRequestHelper)))
    (CategoryRequestHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun CategoryRequestHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "ModifyTable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 l_pageContext))
            (setf (JR.lexicalField this 'f_pageContext) l_pageContext)
            (setf (JR.lexicalField this 'f_hashMap) l_hashMap)
            (jm_getXmlData_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "CategoryRequestHelper()" l_e))))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(unless (fboundp 'jm_getXmlData_0) (cl-defgeneric jm_getXmlData_0 (this)))
(cl-defmethod jm_getXmlData_0 ((this CategoryRequestHelper))
  (let (l_map l_categoryData l_keys l_keyArray l_size l_xmlRequest l_index l_document l_requestNode l_parentCategoryNode l_categoryNode l_childCategoryNode)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_map (jm_getParameterMap_0 (JR.lexicalField this 'f_request)))
            (setf l_categoryData (CategoryData.jm_getInstance_0))
            (setf l_keys (jm_keySet_0 l_map))
            (setf l_keyArray (jm_toArray_0 l_keys))
            (setf l_size (length l_keyArray))
            (if (> l_size 0)
                (progn
                (setf l_xmlRequest (aref l_keyArray 0))
                (setf l_index 1)
                (cl-block jbreak (while (and (< l_index l_size) (not (JR.startsWith l_xmlRequest (CategoryRequestHelper.jstatic_categoryRequest))))
                        (cl-block jcontinue
                    (setf l_xmlRequest (aref l_keyArray l_index))
                    (if (JR.startsWith l_xmlRequest (CategoryRequestHelper.jstatic_categoryRequest))
                        (progn
                        (cl-return-from jbreak))))))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPER))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_xmlRequest this "getXmlData()")))
                (setf l_document (DomDocumentHelper.jm_create_1 l_xmlRequest))
                (setf l_requestNode (DomSearchHelper.jm_getNode_2 (slot-value l_categoryData 'f_REQUEST) (jm_getChildNodes_0 l_document)))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPER))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (XmlDocumentHelper.jm_toString_1 l_document) this "getXmlData()")))
                (jm_setCategoryLoader_1 this l_requestNode)
                (setf l_parentCategoryNode (DomSearchHelper.jm_getNode_2 (slot-value l_categoryData 'f_PARENT) (jm_getChildNodes_0 l_requestNode)))
                (setf l_categoryNode (DomSearchHelper.jm_getNode_2 (slot-value l_categoryData 'f_NAME) (jm_getChildNodes_0 l_parentCategoryNode)))
                (setf (JR.lexicalField this 'f_categoryInterface) (jm_getRootInstanceFromNode_1 (StoreCategoryFactory.jnew_1 (JR.lexicalField this 'f_transformInfoInterface)) l_categoryNode))
                (setf (JR.lexicalField this 'f_categoryInterface) (jm_get_1 (JR.lexicalField this 'f_categoryLoaderInterface) (JR.lexicalField this 'f_categoryInterface)))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPER))
                    (progn
                    (jm_log_0 (JR.lexicalField this 'f_categoryInterface))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Loaded Parent Category" this "getXmlData()")))
                (setf l_childCategoryNode (DomSearchHelper.jm_getNodeNoThrow_2 (slot-value l_categoryData 'f_NAME) (jm_getChildNodes_0 l_requestNode)))
                (if (not (null l_childCategoryNode))
                    (progn
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPER))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Loading Child Category" this "getXmlData()")))
                    (setf (JR.lexicalField this 'f_childCategoryInterface) (jm_getInstance_1 (StoreCategoryFactory.jnew_1 (JR.lexicalField this 'f_transformInfoInterface)) l_childCategoryNode))
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPER))
                        (progn
                        (jm_log_0 (JR.lexicalField this 'f_childCategoryInterface))
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Loaded Child Category" this "getXmlData()"))))
                    (progn
                    (setf (JR.lexicalField this 'f_childCategoryInterface) (JR.lexicalField this 'f_categoryInterface))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getXmlData()" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setCategoryLoader_1) (cl-defgeneric jm_setCategoryLoader_1 (this p1)))
(cl-defmethod jm_setCategoryLoader_1 ((this CategoryRequestHelper) l_requestNode)
  (let (l_storeNameNode l_storeName l_storeFrontInterface l_storeCategoryFactory)
    (cl-block jreturn
        (setf l_storeNameNode (DomSearchHelper.jm_getNode_2 (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) (jm_getChildNodes_0 l_requestNode)))
        (if (not (null l_storeNameNode))
            (progn
            (setf l_storeName (DomNodeHelper.jm_getTextNodeValue_1 l_storeNameNode))
            (if (not (null l_storeName))
                (progn
                (setf l_storeFrontInterface (StoreFrontFactory.jm_getInstance_1 l_storeName))
                (setf (JR.lexicalField this 'f_transformInfoInterface) (TransformInfoBasic.jnew_3 l_storeFrontInterface (JR.lexicalField this 'f_hashMap) (JR.lexicalField this 'f_pageContext)))
                (if (null (JR.lexicalField this 'f_transformInfoInterface))
                    (progn
                    (JR.throw (JR.newException "Exception" "TransformInfo null"))))
                (setf l_storeCategoryFactory (StoreCategoryFactory.jnew_1 (JR.lexicalField this 'f_transformInfoInterface)))
                (setf (JR.lexicalField this 'f_categoryLoaderInterface) (CategoryLoaderFactory.jm_getInstance_1 l_storeCategoryFactory)))
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat "Store Name Error: " l_storeName))))))))))

    
(unless (fboundp 'jm_insert_0) (cl-defgeneric jm_insert_0 (this)))
(cl-defmethod jm_insert_0 ((this CategoryRequestHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Successfully Added the following to the Category table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "inserting" this "insert()")))
            (jm_insert_2 (JR.lexicalField this 'f_categoryLoaderInterface) (JR.lexicalField this 'f_categoryInterface) (JR.lexicalField this 'f_childCategoryInterface))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "insert()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to add item to Category")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "insert()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_delete_0) (cl-defgeneric jm_delete_0 (this)))
(cl-defmethod jm_delete_0 ((this CategoryRequestHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success (JR.concat (JR.concat (JR.concat "Successfully Removed " (slot-value (CategoryData.jm_getInstance_0) 'f_NAME)) "=") (JR.str (jm_getPath_0 (JR.lexicalField this 'f_childCategoryInterface)))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Deleting" this "delete()")))
            (jm_delete_2 (JR.lexicalField this 'f_categoryLoaderInterface) (JR.lexicalField this 'f_categoryInterface) (JR.lexicalField this 'f_childCategoryInterface))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "delete()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (condition-case jcaught (progn
                (setf l_error (JR.concat "Failed to remove category: " (JR.str (jm_getPath_0 (JR.lexicalField this 'f_childCategoryInterface)))))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                    (progn
                    (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "delete()" l_e)))
                (cl-return-from jreturn l_error)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e2 (JR.caught jcaught)))
                (setf l_error "Failed to remove category and show the path of the failed category")
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                    (progn
                    (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "delete()" l_e2)))
                (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_viewCategory_0) (cl-defgeneric jm_viewCategory_0 (this)))
(cl-defmethod jm_viewCategory_0 ((this CategoryRequestHelper))
  (let (l_document l_xmlString l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_document (jm_toXmlDoc_0 (CategoryComponent.jnew_1 (JR.lexicalField this 'f_childCategoryInterface))))
            (setf l_xmlString (XmlDocumentHelper.jm_toString_1 l_document))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_xmlString this "viewCategory()")))
            (cl-return-from jreturn l_xmlString)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to get Category")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "viewCategory()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_viewCategories_0) (cl-defgeneric jm_viewCategories_0 (this)))
(cl-defmethod jm_viewCategories_0 ((this CategoryRequestHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "viewCategories()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to view Categories table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "viewCategories()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this CategoryRequestHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "New Item Successfully added")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "update()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to add Item")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "update()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "CategoryRequestHelper" "ModifyTable")


(JR.classPackage "CategoryRequestHelper" "admin.taghelpers")

