;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.graphics.canvas.transition.progress

(defclass LazyProgressCanvas (ProgressCanvas)
  ())

    
(defun LazyProgressCanvas.jnew_3 (l_title l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'LazyProgressCanvas)))
    (LazyProgressCanvas.jinit_3 this l_title l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun LazyProgressCanvas.jinit_3 (this l_title l_backgroundBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ProgressCanvas" 3 this l_title l_backgroundBasicColor l_foregroundBasicColor) nil)))
  this)

    
(unless (fboundp 'jm_start_0) (cl-defgeneric jm_start_0 (this)))
(cl-defmethod jm_start_0 ((this LazyProgressCanvas))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote ProgressCanvas) (function jm_start_0) this)
        (setf (JR.lexicalField this 'f_hasPainted) nil))))

    
(unless (fboundp 'jm_end_0) (cl-defgeneric jm_end_0 (this)))
(cl-defmethod jm_end_0 ((this LazyProgressCanvas))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END_METHOD_NAME))
            (jm_endActual_0 this)
            (setf (JR.lexicalField this 'f_paintable) (JR.lexicalField this 'f_GAUGE_PAINTABLE))
            (jm_runTask_0 (ImageCacheFactory.jm_getInstance_0))
            (jm_progressEnded_0 (ImageCacheFactory.jm_getInstance_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END_METHOD_NAME)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_inGame_0) (cl-defgeneric jm_inGame_0 (this)))
(cl-defmethod jm_inGame_0 ((this LazyProgressCanvas))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inGameProcessor) (Processor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_endFromInitialLazyLoadingComplete_0) (cl-defgeneric jm_endFromInitialLazyLoadingComplete_0 (this)))
(cl-defmethod jm_endFromInitialLazyLoadingComplete_0 ((this LazyProgressCanvas))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote ProgressCanvas) (function jm_endFromInitialLazyLoadingComplete_0) this)
        (setf (JR.lexicalField this 'f_paintable) (NullPaintable.jm_getInstance_0)))))

    
(unless (fboundp 'jm_endIfPaintedSinceStart_0) (cl-defgeneric jm_endIfPaintedSinceStart_0 (this)))
(cl-defmethod jm_endIfPaintedSinceStart_0 ((this LazyProgressCanvas))
  (let ()
    (cl-block jreturn
        (if (and (eq (JR.lexicalField this 'f_paintable) (JR.lexicalField this 'f_GAUGE_PAINTABLE)) (JR.lexicalField this 'f_hasPainted))
            (progn
            (jm_endFromInitialLazyLoadingComplete_0 this))))))
(JR.inheritStatics "LazyProgressCanvas" "ProgressCanvas")


(JR.classPackage "LazyProgressCanvas" "org.allbinary.graphics.canvas.transition.progress")

