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
;;;; package org.allbinary.game.displayable.canvas

(defclass GameCanvasPauseRunnable (GameRunnable)
  ((f_logUtil :initform nil)
   (f_allBinaryGameCanvas :initform nil)))

    
(defun GameCanvasPauseRunnable.jnew_1 (l_allBinaryGameCanvas)
  (let ((this (make-instance 'GameCanvasPauseRunnable)))
    (GameCanvasPauseRunnable.jinit_1 this l_allBinaryGameCanvas)
    this))

(defun GameCanvasPauseRunnable.jinit_1 (this l_allBinaryGameCanvas)
  (JR.superInit "GameRunnable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_allBinaryGameCanvas) l_allBinaryGameCanvas)))
  this)

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this GameCanvasPauseRunnable))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processLoopSleep_0) (cl-defgeneric jm_processLoopSleep_0 (this)))
(cl-defmethod jm_processLoopSleep_0 ((this GameCanvasPauseRunnable))
  (let (l_features l_isOpenGL l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_features (Features.jm_getInstance_0))
            (setf l_isOpenGL (jm_isDefault_1 l_features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL)))
            (if l_isOpenGL
                (progn
                (jm_processSleep_0 (JR.lexicalField this 'f_allBinaryGameCanvas))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "GameCanvasPauseRunnable" "GameRunnable")


(JR.classPackage "GameCanvasPauseRunnable" "org.allbinary.game.displayable.canvas")

