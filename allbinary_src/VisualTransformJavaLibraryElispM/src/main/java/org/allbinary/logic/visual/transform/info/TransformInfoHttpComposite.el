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
;;;; package org.allbinary.logic.visual.transform.info

(defclass TransformInfoHttpComposite (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_transformInfoInterface :initform nil)))

    
(defun TransformInfoHttpComposite.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'TransformInfoHttpComposite)))
    (TransformInfoHttpComposite.jinit_1 this l_transformInfoInterface)
    this))

(defun TransformInfoHttpComposite.jinit_1 (this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "View Name: " (jm_getName_0 l_transformInfoInterface)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
        (setf (JR.lexicalField this 'f_transformInfoInterface) l_transformInfoInterface)))
  this)

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this TransformInfoHttpComposite))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_transformInfoInterface)))))

    
(unless (fboundp 'jm_getWeblisketSession_0) (cl-defgeneric jm_getWeblisketSession_0 (this)))
(cl-defmethod jm_getWeblisketSession_0 ((this TransformInfoHttpComposite))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (WeblisketSession.jnew_2 (jm_getPropertiesHashMap_0 this) (jm_getPageContext_0 this))))))

    
(unless (fboundp 'jm_getPageContext_0) (cl-defgeneric jm_getPageContext_0 (this)))
(cl-defmethod jm_getPageContext_0 ((this TransformInfoHttpComposite))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getPageContext_0 (JR.lexicalField this 'f_transformInfoInterface))))))

    
(unless (fboundp 'jm_getPropertiesHashMap_0) (cl-defgeneric jm_getPropertiesHashMap_0 (this)))
(cl-defmethod jm_getPropertiesHashMap_0 ((this TransformInfoHttpComposite))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getPropertiesHashMap_0 (JR.lexicalField this 'f_transformInfoInterface))))))


(JR.classPackage "TransformInfoHttpComposite" "org.allbinary.logic.visual.transform.info")

