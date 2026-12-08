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
;;;; package org.allbinary.logic.visual.transform.info.objectConfig

(defclass TransformInfoObjectConfigAndManipulatorFactory (TransformInfoObjectConfigAndManipulatorFactoryBase)
  ((f_logUtil :initform nil)))

(defvar TransformInfoObjectConfigAndManipulatorFactory.jcell_instance :jnone)
(defun TransformInfoObjectConfigAndManipulatorFactory.jstatic_instance ()
  (when (eq TransformInfoObjectConfigAndManipulatorFactory.jcell_instance :jnone) (setq TransformInfoObjectConfigAndManipulatorFactory.jcell_instance nil) (setq TransformInfoObjectConfigAndManipulatorFactory.jcell_instance (TransformInfoObjectConfigAndManipulatorFactory.jnew_0)))
  TransformInfoObjectConfigAndManipulatorFactory.jcell_instance)
(defun TransformInfoObjectConfigAndManipulatorFactory.jset_instance (value) (setq TransformInfoObjectConfigAndManipulatorFactory.jcell_instance value))
(gv-define-simple-setter TransformInfoObjectConfigAndManipulatorFactory.jstatic_instance TransformInfoObjectConfigAndManipulatorFactory.jset_instance)

    
(defun TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransformInfoObjectConfigAndManipulatorFactory.jstatic_instance)))))

    
(defun TransformInfoObjectConfigAndManipulatorFactory.jnew_0 ()
  (let ((this (make-instance 'TransformInfoObjectConfigAndManipulatorFactory)))
    (TransformInfoObjectConfigAndManipulatorFactory.jinit_0 this)
    this))

(defun TransformInfoObjectConfigAndManipulatorFactory.jinit_0 (this)
  (JR.superInit "TransformInfoObjectConfigAndManipulatorFactoryBase" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(JR.defmethod jm_getInstance_3 ((this TransformInfoObjectConfigAndManipulatorFactory) l_abeClientInformation l_transformInfoInterface l_objectConfigFileAbPath)
  (JR.overload (list
    (list (lambda ( l_abeClientInformation l_transformInfoInterface l_objectConfigFileAbPath) 
  (let (l_data)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_data (jm_get_1 (CryptFileReader.jnew_2 (slot-value (TransformInfoObjectConfigData.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION) (slot-value (TransformInfoObjectConfigData.jm_getInstance_0) 'f_ENCRYPTED_EXTENSION)) l_objectConfigFileAbPath))
            (cl-return-from jreturn (jm_getInstance_3 this l_abeClientInformation l_transformInfoInterface (DomDocumentHelper.jm_create_1 l_data)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Could Not Load Object Config" (TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_INSTANCE) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:AbeClientInformationInterface" "L:TransformInfoInterface" "L:AbPath"))
    (list (lambda ( l_abeClientInformation l_transformInfoInterface l_document) 
  (let (l_stringValidationUtil l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (if (and (not (null l_transformInfoInterface)) (not (jm_isEmpty_1 l_stringValidationUtil (jm_getStoreName_0 l_transformInfoInterface))))
                (progn
                (cl-return-from jreturn (GenericStoreTransformInfoObjectConfig.jnew_3 l_abeClientInformation l_transformInfoInterface l_document)))
                (progn
                (cl-return-from jreturn (TransformInfoObjectConfig.jnew_2 l_transformInfoInterface l_document))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed To Get Instance: ")
            (if (not (null l_transformInfoInterface))
                (progn
                (setf l_error (JR.concat l_error (jm_getName_0 l_transformInfoInterface)))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) (TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0) "getInstance(document)" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:AbeClientInformationInterface" "L:TransformInfoInterface" "L:Document"))) l_abeClientInformation l_transformInfoInterface l_objectConfigFileAbPath))

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this TransformInfoObjectConfigAndManipulatorFactory) l_abeClientInformation l_transformInfoInterface)
  (let (l_stringValidationUtil l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (if (and (not (null l_transformInfoInterface)) (not (jm_isEmpty_1 l_stringValidationUtil (jm_getStoreName_0 l_transformInfoInterface))))
                (progn
                (cl-return-from jreturn (GenericStoreTransformInfoObjectConfig.jnew_2 l_abeClientInformation l_transformInfoInterface)))
                (progn
                (cl-return-from jreturn (TransformInfoObjectConfig.jnew_1 l_transformInfoInterface))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed To Get Instance: ")
            (if (not (null l_transformInfoInterface))
                (progn
                (setf l_error (JR.concat l_error (jm_getName_0 l_transformInfoInterface)))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) (TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_INSTANCE) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    (JR.inheritStatics "TransformInfoObjectConfigAndManipulatorFactory" "TransformInfoObjectConfigAndManipulatorFactoryBase")


(JR.classPackage "TransformInfoObjectConfigAndManipulatorFactory" "org.allbinary.logic.visual.transform.info.objectConfig")

