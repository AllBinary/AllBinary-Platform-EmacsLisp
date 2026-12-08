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

(defclass PlatformFormInputMappingFactory (JObject)
  ((f_logUtil :initform nil)
   (f_inputToGameKeyMapping :initform nil)))

(defvar PlatformFormInputMappingFactory.jcell_instance :jnone)
(defun PlatformFormInputMappingFactory.jstatic_instance ()
  (when (eq PlatformFormInputMappingFactory.jcell_instance :jnone) (setq PlatformFormInputMappingFactory.jcell_instance nil) (setq PlatformFormInputMappingFactory.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  PlatformFormInputMappingFactory.jcell_instance)
(defun PlatformFormInputMappingFactory.jset_instance (value) (setq PlatformFormInputMappingFactory.jcell_instance value))
(gv-define-simple-setter PlatformFormInputMappingFactory.jstatic_instance PlatformFormInputMappingFactory.jset_instance)

(defun PlatformFormInputMappingFactory.jnew_0 ()
  (let ((this (make-instance 'PlatformFormInputMappingFactory)))
    (PlatformFormInputMappingFactory.jinit_0 this)
    this))

(defun PlatformFormInputMappingFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_inputToGameKeyMapping) (InputToGameKeyMapping.jm_getNullInstance_0))
  this)

    
(defun PlatformFormInputMappingFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (PlatformFormInputMappingFactory.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (PlatformFormInputMappingFactory.jstatic_instance) (PlatformFormInputMappingFactory.jnew_0))))
        (cl-return-from jreturn (PlatformFormInputMappingFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getOrCreate_0) (cl-defgeneric jm_getOrCreate_0 (this)))
(cl-defmethod jm_getOrCreate_0 ((this PlatformFormInputMappingFactory))
  (let (l_pcKeyFactory l_inputToGameKeyMapping l_gameKeyFactory l_basicTouchInputFactory l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (eq (JR.lexicalField this 'f_inputToGameKeyMapping) (InputToGameKeyMapping.jm_getNullInstance_0))
                (progn
                (setf l_pcKeyFactory (PCKeyFactory.jm_getInstance_0))
                (setf l_inputToGameKeyMapping (InputToGameKeyMapping.jnew_0))
                (setf l_gameKeyFactory (GameKeyFactory.jm_getInstance_0))
                (setf l_basicTouchInputFactory (BasicTouchInputFactory.jm_getInstance_0))
                (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_UP) (slot-value l_pcKeyFactory 'f_DPAD_UP))
                (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_DOWN) (slot-value l_pcKeyFactory 'f_DPAD_DOWN))
                (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_LEFT) (slot-value l_pcKeyFactory 'f_DPAD_LEFT))
                (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_RIGHT) (slot-value l_pcKeyFactory 'f_DPAD_RIGHT))
                (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM1) (slot-value l_pcKeyFactory 'f_ENTER))
                (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_UP) (slot-value l_basicTouchInputFactory 'f_UP))
                (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_LEFT) (slot-value l_basicTouchInputFactory 'f_LEFT))
                (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_RIGHT) (slot-value l_basicTouchInputFactory 'f_RIGHT))
                (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_DOWN) (slot-value l_basicTouchInputFactory 'f_DOWN))
                (setf (JR.lexicalField this 'f_inputToGameKeyMapping) l_inputToGameKeyMapping)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (cl-return-from jreturn (JR.lexicalField this 'f_inputToGameKeyMapping)))))


(JR.classPackage "PlatformFormInputMappingFactory" "org.allbinary.game.input")

