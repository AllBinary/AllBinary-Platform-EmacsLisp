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
;;;; package org.allbinary.game.input

(defclass PlatformInputMappingFactory (JObject)
  ((f_logUtil :initform nil)
   (f_inputToGameKeyMapping :initform nil)))

(defvar PlatformInputMappingFactory.jcell_instance :jnone)
(defun PlatformInputMappingFactory.jstatic_instance ()
  (when (eq PlatformInputMappingFactory.jcell_instance :jnone) (setq PlatformInputMappingFactory.jcell_instance nil) (setq PlatformInputMappingFactory.jcell_instance (PlatformInputMappingFactory.jnew_0)))
  PlatformInputMappingFactory.jcell_instance)
(defun PlatformInputMappingFactory.jset_instance (value) (setq PlatformInputMappingFactory.jcell_instance value))
(gv-define-simple-setter PlatformInputMappingFactory.jstatic_instance PlatformInputMappingFactory.jset_instance)

(defun PlatformInputMappingFactory.jnew_0 ()
  (let ((this (make-instance 'PlatformInputMappingFactory)))
    (PlatformInputMappingFactory.jinit_0 this)
    this))

(defun PlatformInputMappingFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_inputToGameKeyMapping) (PersistentInputMapping.jm_getNullInstance_0))
  this)

    
(defun PlatformInputMappingFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PlatformInputMappingFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getPersistentInputMappingInstance_0) (cl-defgeneric jm_getPersistentInputMappingInstance_0 (this)))
(cl-defmethod jm_getPersistentInputMappingInstance_0 ((this PlatformInputMappingFactory))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (eq (JR.lexicalField this 'f_inputToGameKeyMapping) (PersistentInputMapping.jm_getNullInstance_0))
                (progn
                (setf (JR.lexicalField this 'f_inputToGameKeyMapping) (MotionLaptopGameInputMapping.jnew_0))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (cl-return-from jreturn (JR.lexicalField this 'f_inputToGameKeyMapping)))))


(JR.classPackage "PlatformInputMappingFactory" "org.allbinary.game.input")

