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

(defclass InventorySearch (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_basicItemData :initform nil)
   (f_searchRequest :initform nil)))

(JR.registerInterfaces (quote InventorySearch) (quote (InventoryViewSearchInterface )))

    
(defun InventorySearch.jnew_1 (l_searchRequest)
  (let ((this (make-instance 'InventorySearch)))
    (InventorySearch.jinit_1 this l_searchRequest)
    this))

(defun InventorySearch.jinit_1 (this l_searchRequest)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_searchRequest) l_searchRequest)))
  this)

    
(unless (fboundp 'jm_searchSingleStaticPage_0) (cl-defgeneric jm_searchSingleStaticPage_0 (this)))
(cl-defmethod jm_searchSingleStaticPage_0 ((this InventorySearch))
  (let (l_storeFront l_searchParams l_columnValueHashMap l_file l_stringBuffer l_filePath)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_storeFront (jm_getStoreFront_0 (JR.lexicalField this 'f_searchRequest)))
            (setf l_searchParams (jm_getParams_0 (JR.lexicalField this 'f_searchRequest)))
            (setf l_columnValueHashMap (jm_get_0 l_searchParams))
            (setf l_file (jm_getFile_2 (StaticPagesEntity.jnew_0) (jm_getName_0 l_storeFront) (jm_all_1 (Replace.jnew_2 "-" (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)) (jm_get_1 l_columnValueHashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_KEYWORDS)))))
            (if (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_file)
                (progn
                (cl-return-from jreturn nil))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer (jm_getCurrentHostName_0 l_storeFront))
                (jm_append_1 l_stringBuffer (jm_getCurrentHostNamePath_0 l_storeFront))
                (jm_append_1 l_stringBuffer (jm_getStaticPath_0 l_storeFront))
                (jm_append_1 l_stringBuffer l_file)
                (jm_append_1 l_stringBuffer (jm_getEndPage_0 (jm_getParams_0 (JR.lexicalField this 'f_searchRequest))))
                (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_EXTENSION_SEP))
                (jm_append_1 l_stringBuffer (slot-value (InputOutputTypeData.jm_getInstance_0) 'f_DEFAULT))
                (setf l_filePath (jm_all_1 (Replace.jnew_2 (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE) "%20") (jm_toString_0 l_stringBuffer)))
                (cl-return-from jreturn l_filePath)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRODUCTSEARCHLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "searchSingleStaticPage" l_e)))
            (JR.throw (JR.newException "Exception" "Failed retrieve Single Product Page Static")))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_searchSingleDynamicPage_0) (cl-defgeneric jm_searchSingleDynamicPage_0 (this)))
(cl-defmethod jm_searchSingleDynamicPage_0 ((this InventorySearch))
  (let (l_str)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_str (jm_search_0 this))
            (cl-return-from jreturn (aref l_str (jm_intValue_0 (jm_getStartPageInt_0 (jm_getParams_0 (JR.lexicalField this 'f_searchRequest))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRODUCTSEARCHLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "searchSingleDynamicPage" l_e)))
            (JR.throw (JR.newException "Exception" "Failed retrieve Single Product Page Dynamically")))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_search_0) (cl-defgeneric jm_search_0 (this)))
(cl-defmethod jm_search_0 ((this InventorySearch))
  (let (l_abeClientInformation l_inventorySearchUtil l_vector)
    (cl-block jreturn
        (setf l_abeClientInformation (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
        (setf l_inventorySearchUtil (InventorySearchUtil.jm_getInstance_0))
        (setf l_vector (jm_getBasicItemIdColumn_1 l_inventorySearchUtil (JR.lexicalField this 'f_searchRequest)))
        (cl-return-from jreturn (jm_search_3 l_inventorySearchUtil l_abeClientInformation (JR.lexicalField this 'f_searchRequest) l_vector)))))

    
(unless (fboundp 'jm_getProduct_1) (cl-defgeneric jm_getProduct_1 (this p1)))
(cl-defmethod jm_getProduct_1 ((this InventorySearch) l_product)
  (let (l_abeClientInformation)
    (cl-block jreturn
        (setf l_abeClientInformation (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
        (cl-return-from jreturn (jm_getProduct_3 (InventorySearchProductUtil.jm_getInstance_0) l_abeClientInformation (JR.lexicalField this 'f_searchRequest) l_product)))))
(JR.inheritStatics "InventorySearch" "InventoryViewSearchInterface")


(JR.classPackage "InventorySearch" "views.generic.inventory")

