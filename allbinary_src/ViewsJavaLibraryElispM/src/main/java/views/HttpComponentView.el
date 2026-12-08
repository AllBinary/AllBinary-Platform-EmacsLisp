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
;;;; package views

(defclass HttpComponentView (TransformInfoHttpComposite)
  ((f_logUtil :initform nil)
   (f_abeClientInformation :initform nil)
   (f_domNodeInterfaceVector :initform nil)
   (f_transformDocumentInterface :initform nil)
   (f_NO_TYPE :initform 0)))

(JR.registerInterfaces (quote HttpComponentView) (quote (TransformInterface )))

    
(defun HttpComponentView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'HttpComponentView)))
    (HttpComponentView.jinit_1 this l_transformInfoInterface)
    this))

(defun HttpComponentView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformInfoHttpComposite" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_abeClientInformation) (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_NO_TYPE) 0) nil)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "View Name: " (jm_getName_0 l_transformInfoInterface)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
        (setf (JR.lexicalField this 'f_domNodeInterfaceVector) (BasicArrayListD.jnew_0))
        (jm_setTransformDocumentInterface_1 this (TransformHttpRequestDocumentFactory.jm_getInstance_2 (jm_getPageContext_0 this) (jm_getWeblisketSession_0 this)))))
  this)

    
(unless (fboundp 'jm_getTypeId_0) (cl-defgeneric jm_getTypeId_0 (this)))
(cl-defmethod jm_getTypeId_0 ((this HttpComponentView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_NO_TYPE)))))

    
(unless (fboundp 'jm_getTransformDocumentInterface_0) (cl-defgeneric jm_getTransformDocumentInterface_0 (this)))
(cl-defmethod jm_getTransformDocumentInterface_0 ((this HttpComponentView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_transformDocumentInterface)))))

    
(unless (fboundp 'jm_setTransformDocumentInterface_1) (cl-defgeneric jm_setTransformDocumentInterface_1 (this p1)))
(cl-defmethod jm_setTransformDocumentInterface_1 ((this HttpComponentView) l_transformDocumentInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_transformDocumentInterface) l_transformDocumentInterface))))

    
(unless (fboundp 'jm_addDomNodeInterface_1) (cl-defgeneric jm_addDomNodeInterface_1 (this p1)))
(cl-defmethod jm_addDomNodeInterface_1 ((this HttpComponentView) l_domNodeInterface)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_domNodeInterfaceVector) l_domNodeInterface))))

    
(unless (fboundp 'jm_toXmlDoc_0) (cl-defgeneric jm_toXmlDoc_0 (this)))
(cl-defmethod jm_toXmlDoc_0 ((this HttpComponentView))
  (let (l_size l_domNodeInterface l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_size (jm_size_0 (JR.lexicalField this 'f_domNodeInterfaceVector)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_domNodeInterface (jm_get_1 (JR.lexicalField this 'f_domNodeInterfaceVector) l_index))
                (jm_appendChild_1 (jm_getBaseNode_0 (JR.lexicalField this 'f_transformDocumentInterface)) (jm_toXmlNode_1 l_domNodeInterface (jm_getDoc_0 (JR.lexicalField this 'f_transformDocumentInterface)))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn (jm_getDoc_0 (jm_getTransformDocumentInterface_0 this)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "toXmlDoc()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getDoc_0) (cl-defgeneric jm_getDoc_0 (this)))
(cl-defmethod jm_getDoc_0 ((this HttpComponentView))
  (let (l_document l_node l_dataNode)
    (cl-block jreturn
        (setf l_document (jm_getDataDocument_0 (jm_getTransformInfoInterface_0 this)))
        (setf l_node (DomNodeHelper.jm_getFirstChildElement_1 l_document))
        (if (not (null l_node))
            (progn
            (setf l_dataNode (jm_importNode_2 (jm_getDoc_0 (jm_getTransformDocumentInterface_0 this)) l_node t))
            (if (not (null l_dataNode))
                (progn
                (jm_appendChild_1 (jm_getBaseNode_0 (jm_getTransformDocumentInterface_0 this)) l_dataNode)))))
        (cl-return-from jreturn (jm_getDoc_0 (jm_getTransformDocumentInterface_0 this))))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this HttpComponentView))
  (let (l_success l_result)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_toXmlDoc_0 this)
            (setf l_success (XmlDocumentHelper.jm_toString_1 (jm_getDoc_0 this)))
            (setf l_result (jm_translate_1 (BasicTransformer.jnew_2 (JR.lexicalField this 'f_abeClientInformation) (jm_getTransformInfoInterface_0 this)) l_success))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this HttpComponentView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote TransformInfoHttpComposite) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "HttpComponentView" "TransformInfoHttpComposite")
(JR.inheritStatics "HttpComponentView" "TransformInterface")


(JR.classPackage "HttpComponentView" "views")

