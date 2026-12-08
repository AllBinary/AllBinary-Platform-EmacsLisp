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
;;;; package org.allbinary.game.displayable

(defclass RepaintRunnable (ARunnable)
  ((f_canvas :initform nil)))

    
(defun RepaintRunnable.jnew_1 (l_canvas)
  (let ((this (make-instance 'RepaintRunnable)))
    (RepaintRunnable.jinit_1 this l_canvas)
    this))

(defun RepaintRunnable.jinit_1 (this l_canvas)
  (JR.superInit "ARunnable" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_canvas) l_canvas)))
  this)

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this RepaintRunnable))
  (let (l_commonStrings l_logUtil)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_repaint_0 (JR.lexicalField this 'f_canvas))
            (jm_process_0 (DisplayInfoSingleton.jm_getInstance_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "RepaintRunnable" "ARunnable")


(JR.classPackage "RepaintRunnable" "org.allbinary.game.displayable")

