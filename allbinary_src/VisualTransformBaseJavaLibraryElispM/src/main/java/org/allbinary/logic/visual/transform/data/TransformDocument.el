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
;;;; package org.allbinary.logic.visual.transform.data

(defclass TransformDocument (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_baseNode :initform nil)
   (f_document :initform nil)))

(JR.registerInterfaces (quote TransformDocument) (quote (TransformDocumentInterface )))

    
(defun TransformDocument.jnew_0 ()
  (let ((this (make-instance 'TransformDocument)))
    (TransformDocument.jinit_0 this)
    this))

(defun TransformDocument.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
  (let (l_allbinaryNode)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf (JR.lexicalField this 'f_document) (DomDocumentHelper.jm_create_0))
            (setf l_allbinaryNode (jm_createElement_1 (JR.lexicalField this 'f_document) "allbinary"))
            (setf (JR.lexicalField this 'f_baseNode) l_allbinaryNode)
            (jm_appendChild_1 (JR.lexicalField this 'f_document) (JR.lexicalField this 'f_baseNode))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_log_0 this) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(unless (fboundp 'jm_getBaseNode_0) (cl-defgeneric jm_getBaseNode_0 (this)))
(cl-defmethod jm_getBaseNode_0 ((this TransformDocument))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_baseNode)))))

    
(unless (fboundp 'jm_getDoc_0) (cl-defgeneric jm_getDoc_0 (this)))
(cl-defmethod jm_getDoc_0 ((this TransformDocument))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_document)))))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this TransformDocument))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (if (not (null (JR.lexicalField this 'f_baseNode)))
            (progn
            (jm_append_1 l_stringBuffer "BaseNode: ")
            (jm_append_1 l_stringBuffer (jm_getNodeName_0 (JR.lexicalField this 'f_baseNode))))
            (progn
            (jm_append_1 l_stringBuffer "Log-Error: BaseNode is Null")))
        (jm_append_1 l_stringBuffer (JR.unescape "\\nDocument: "))
        (jm_append_1 l_stringBuffer (XmlDocumentHelper.jm_toString_1 (JR.lexicalField this 'f_document)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "TransformDocument" "TransformDocumentInterface")


(JR.classPackage "TransformDocument" "org.allbinary.logic.visual.transform.data")

