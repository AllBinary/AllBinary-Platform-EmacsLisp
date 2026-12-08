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
;;;; package org.allbinary.logic.control.workflow.request

(defclass BasicWorkFlow (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_workFlowDoc :initform nil)
   (f_workFlowName :initform nil)
   (f_storeName :initform nil)))

    
(defun BasicWorkFlow.jnew_0 ()
  (let ((this (make-instance 'BasicWorkFlow)))
    (BasicWorkFlow.jinit_0 this)
    this))

(defun BasicWorkFlow.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
  (let (l_workFlowNode)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_workFlowName) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (setf (JR.lexicalField this 'f_workFlowDoc) (DomDocumentHelper.jm_create_0))
        (setf l_workFlowNode (jm_createElement_1 (JR.lexicalField this 'f_workFlowDoc) (slot-value (WorkFlowData.jm_getInstance_0) 'f_WORKFLOW)))
        (jm_appendChild_1 (JR.lexicalField this 'f_workFlowDoc) l_workFlowNode)))
  this)

    
(defun BasicWorkFlow.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'BasicWorkFlow)))
    (BasicWorkFlow.jinit_2 this l_hashMap l_pageContext)
    this))

(defun BasicWorkFlow.jinit_2 (this l_hashMap l_pageContext)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
  (let (l_weblisketSession l_requestHashMap)
    (cl-block jreturn
        (setf l_weblisketSession (WeblisketSession.jnew_2 l_hashMap l_pageContext))
        (setf (JR.lexicalField this 'f_storeName) (jm_getStoreName_0 l_weblisketSession))
        (setf l_requestHashMap (jm_toHashMap_0 (RequestParams.jnew_1 l_pageContext)))
        (setf (JR.lexicalField this 'f_workFlowName) (jm_get_1 l_requestHashMap (slot-value (WorkFlowData.jm_getInstance_0) 'f_NAME)))
        (setf (JR.lexicalField this 'f_workFlowDoc) (DomDocumentHelper.jm_create_1 (jm_get_1 l_requestHashMap (slot-value (WorkFlowData.jm_getInstance_0) 'f_DATA))))))
  this)

    
(defun BasicWorkFlow.jnew_1 (l_hashMap)
  (let ((this (make-instance 'BasicWorkFlow)))
    (BasicWorkFlow.jinit_1 this l_hashMap)
    this))

(defun BasicWorkFlow.jinit_1 (this l_hashMap)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_workFlowName) (jm_get_1 l_hashMap (slot-value (WorkFlowData.jm_getInstance_0) 'f_NAME)))
        (setf (JR.lexicalField this 'f_storeName) (jm_get_1 l_hashMap (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)))
        (setf (JR.lexicalField this 'f_workFlowDoc) (DomDocumentHelper.jm_create_1 (jm_get_1 l_hashMap (slot-value (WorkFlowData.jm_getInstance_0) 'f_DATA))))))
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this BasicWorkFlow))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_workFlowName)))))

    
(unless (fboundp 'jm_getStoreName_0) (cl-defgeneric jm_getStoreName_0 (this)))
(cl-defmethod jm_getStoreName_0 ((this BasicWorkFlow))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_storeName)))))

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this BasicWorkFlow))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getName_0 this)))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this BasicWorkFlow))
  (let (l_values l_calendar l_time)
    (cl-block jreturn
        (setf l_values (BasicArrayListD.jnew_0))
        (jm_add_1 l_values (JR.lexicalField this 'f_workFlowName))
        (jm_add_1 l_values (JR.lexicalField this 'f_storeName))
        (jm_add_1 l_values (XmlDocumentHelper.jm_toString_1 (JR.lexicalField this 'f_workFlowDoc)))
        (setf l_calendar (Calendar.jm_getInstance_0))
        (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
        (jm_add_1 l_values l_time)
        (jm_add_1 l_values l_time)
        (cl-return-from jreturn l_values))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this BasicWorkFlow))
  (let (l_hashMap l_calendar l_time)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (slot-value (WorkFlowData.jm_getInstance_0) 'f_NAME) (JR.lexicalField this 'f_workFlowName))
        (jm_put_2 l_hashMap (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) (JR.lexicalField this 'f_storeName))
        (jm_put_2 l_hashMap (slot-value (WorkFlowData.jm_getInstance_0) 'f_DATA) (XmlDocumentHelper.jm_toString_1 (JR.lexicalField this 'f_workFlowDoc)))
        (setf l_calendar (Calendar.jm_getInstance_0))
        (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
        (jm_put_2 l_hashMap (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED) l_time)
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this BasicWorkFlow) l_document)
  (let (l_hashMap l_keySet l_node l_nameArray l_size l_name l_value l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_hashMap (jm_toHashMap_0 this))
            (setf l_keySet (jm_keySet_0 l_hashMap))
            (setf l_node (jm_createElement_1 l_document (slot-value (WorkFlowData.jm_getInstance_0) 'f_WORKFLOW)))
            (setf l_nameArray (jm_toArray_0 l_keySet))
            (setf l_size (length l_nameArray))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_name (aref l_nameArray l_index))
                (setf l_value (jm_get_1 l_hashMap l_name))
                (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document l_name l_value)))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn l_node)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "toXmlNode()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toXmlDoc_0) (cl-defgeneric jm_toXmlDoc_0 (this)))
(cl-defmethod jm_toXmlDoc_0 ((this BasicWorkFlow))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_workFlowDoc))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "toXmlDoc()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this BasicWorkFlow))
  (let (l_returnBoolean)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_returnBoolean t)
            (if (null (JR.lexicalField this 'f_workFlowName))
                (progn
                (setf l_returnBoolean nil)))
            (cl-return-from jreturn l_returnBoolean)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this BasicWorkFlow))
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (if (null (JR.lexicalField this 'f_workFlowName))
                (progn
                (jm_append_1 l_stringBuffer "No WorkFlow name specified.")))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Getting Validation Info"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this BasicWorkFlow))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this BasicWorkFlow) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))


(JR.classPackage "BasicWorkFlow" "org.allbinary.logic.control.workflow.request")

