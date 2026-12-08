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
;;;; package org.allbinary.graphics.opengles.renderer

(defclass EmulatorCustomRenderer (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_renderStrings :initform nil)))

(defun EmulatorCustomRenderer.jnew_0 ()
  (let ((this (make-instance 'EmulatorCustomRenderer)))
    (EmulatorCustomRenderer.jinit_0 this)
    this))

(defun EmulatorCustomRenderer.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_renderStrings) (RendererStrings.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_onSurfaceCreated_2) (cl-defgeneric jm_onSurfaceCreated_2 (this p1 p2)))
(cl-defmethod jm_onSurfaceCreated_2 ((this EmulatorCustomRenderer) l_gl l_eglConfig)
  (let (l_initEmulatorFactory l_WAIT_FOR_EMULATOR)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_renderStrings) 'f_ON_SURFACE_CREATED))
        (setf l_initEmulatorFactory (InitEmulatorFactory.jm_getInstance_0))
        (if (not (jm_isInitEmulator_0 l_initEmulatorFactory))
            (progn
            (condition-case jcaught (progn
                (setf l_WAIT_FOR_EMULATOR "Waiting on Emulator Initialization")
                (cl-block jbreak (while (not (jm_isInitEmulator_0 l_initEmulatorFactory))
                        (cl-block jcontinue
                    (PreLogUtil.jm_put_3 l_WAIT_FOR_EMULATOR this (slot-value (JR.lexicalField this 'f_renderStrings) 'f_ON_SURFACE_CREATED))
                    (Thread.jm_sleep_1 180))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_renderStrings) 'f_ON_SURFACE_CREATED) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))))


(JR.classPackage "EmulatorCustomRenderer" "org.allbinary.graphics.opengles.renderer")

