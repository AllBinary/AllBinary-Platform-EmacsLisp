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

(defclass TransformInfoObjectConfigNoManipulationFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar TransformInfoObjectConfigNoManipulationFactory.jcell_instance :jnone)
(defun TransformInfoObjectConfigNoManipulationFactory.jstatic_instance ()
  (when (eq TransformInfoObjectConfigNoManipulationFactory.jcell_instance :jnone) (setq TransformInfoObjectConfigNoManipulationFactory.jcell_instance nil) (setq TransformInfoObjectConfigNoManipulationFactory.jcell_instance (TransformInfoObjectConfigNoManipulationFactory.jnew_0)))
  TransformInfoObjectConfigNoManipulationFactory.jcell_instance)
(defun TransformInfoObjectConfigNoManipulationFactory.jset_instance (value) (setq TransformInfoObjectConfigNoManipulationFactory.jcell_instance value))
(gv-define-simple-setter TransformInfoObjectConfigNoManipulationFactory.jstatic_instance TransformInfoObjectConfigNoManipulationFactory.jset_instance)

    
(defun TransformInfoObjectConfigNoManipulationFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransformInfoObjectConfigNoManipulationFactory.jstatic_instance)))))

    
(defun TransformInfoObjectConfigNoManipulationFactory.jnew_0 ()
  (let ((this (make-instance 'TransformInfoObjectConfigNoManipulationFactory)))
    (TransformInfoObjectConfigNoManipulationFactory.jinit_0 this)
    this))

(defun TransformInfoObjectConfigNoManipulationFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this TransformInfoObjectConfigNoManipulationFactory) l_transformInfoInterface l_objectConfigFileAbPath)
  (let (l_transformInfoObjectConfigData l_data l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_transformInfoObjectConfigData (TransformInfoObjectConfigData.jm_getInstance_0))
            (setf l_data (jm_get_1 (CryptFileReader.jnew_2 (slot-value l_transformInfoObjectConfigData 'f_UNCRYPTED_EXTENSION) (slot-value (jm_getInstance_0 l_transformInfoObjectConfigData) 'f_ENCRYPTED_EXTENSION)) l_objectConfigFileAbPath))
            (cl-return-from jreturn (TransformInfoObjectConfig.jnew_2 l_transformInfoInterface (DomDocumentHelper.jm_create_1 l_data)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Could Not Load Object Config" this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "TransformInfoObjectConfigNoManipulationFactory" "org.allbinary.logic.visual.transform.info.objectConfig")

