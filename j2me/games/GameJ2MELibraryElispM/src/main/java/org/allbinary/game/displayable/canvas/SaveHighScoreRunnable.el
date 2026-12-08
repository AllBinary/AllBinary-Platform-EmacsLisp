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

(defclass SaveHighScoreRunnable (JObject)
  ((f_progressCanvas :initform nil)
   (f_isLast :initform nil)
   (f_textBox :initform nil)))

(JR.registerInterfaces (quote SaveHighScoreRunnable) (quote (Runnable )))

    
(defun SaveHighScoreRunnable.jnew_2 (l_isLast l_textBox)
  (let ((this (make-instance 'SaveHighScoreRunnable)))
    (SaveHighScoreRunnable.jinit_2 this l_isLast l_textBox)
    this))

(defun SaveHighScoreRunnable.jinit_2 (this l_isLast l_textBox)
    (setf (slot-value this 'f_progressCanvas) (ProgressCanvasFactory.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_isLast) l_isLast)
        (setf (JR.lexicalField this 'f_textBox) l_textBox)))
  this)

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this SaveHighScoreRunnable))
  (let (l_logUtil l_commonStrings)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (condition-case jcaught (progn
            (if (JR.lexicalField this 'f_isLast)
                (progn
                (jm_submit_0 (JR.lexicalField this 'f_textBox)))
                (progn
                (jm_saveHighScore_0 (JR.lexicalField this 'f_textBox))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) this "run" l_e)
            (jm_end_0 (JR.lexicalField this 'f_progressCanvas)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "SaveHighScoreRunnable" "Runnable")


(JR.classPackage "SaveHighScoreRunnable" "org.allbinary.game.displayable.canvas")

