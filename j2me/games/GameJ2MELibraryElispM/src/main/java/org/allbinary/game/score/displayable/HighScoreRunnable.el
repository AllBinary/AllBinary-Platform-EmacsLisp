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
;;;; package org.allbinary.game.score.displayable

(defclass HighScoreRunnable (ARunnable)
  ((f_highScoresCanvas :initform nil)))

    
(defun HighScoreRunnable.jnew_1 (l_highScoresCanvas)
  (let ((this (make-instance 'HighScoreRunnable)))
    (HighScoreRunnable.jinit_1 this l_highScoresCanvas)
    this))

(defun HighScoreRunnable.jinit_1 (this l_highScoresCanvas)
  (JR.superInit "ARunnable" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_highScoresCanvas) l_highScoresCanvas)))
  this)

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this HighScoreRunnable))
  (let (l_commonStrings l_logUtil l_highScoresCanvas l_isHTML l_stringMaker l_systemWrapper l_currentTimeMillis)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_highScoresCanvas (JR.lexicalField this 'f_highScoresCanvas))
        (condition-case jcaught (progn
            (setf l_isHTML (J2MEUtil.jm_isHTML_0))
            (if (not l_isHTML)
                (progn
                (cl-block jbreak (while (not (slot-value l_highScoresCanvas 'f_hasPainted))
                        (cl-block jcontinue
                    nil)))
                (setf (slot-value l_highScoresCanvas 'f_hasPainted) nil)))
            (setf l_stringMaker (StringMaker.jnew_0))
            (setf l_systemWrapper (ABSystemWrapper.jm_getInstance_0))
            (setf l_currentTimeMillis (jm_currentTimeMillis_0 l_systemWrapper))
            (jm_putF_3 l_logUtil (jm_toString_0 (jm_appendlong_1 (jm_append_1 l_stringMaker "HighScoresCanvas - Request repaint to be sure: ") l_currentTimeMillis)) this (slot-value l_commonStrings 'f_RUN))
            (jm_onChangeRepaint_1 (slot-value l_highScoresCanvas 'f_repaintBehavior) l_highScoresCanvas)
            (if (not l_isHTML)
                (progn
                (cl-block jbreak (while (not (slot-value l_highScoresCanvas 'f_hasPainted))
                        (cl-block jcontinue
                    nil)))))
            (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
            (jm_putF_3 l_logUtil (jm_toString_0 (jm_appendlong_1 (jm_append_1 l_stringMaker "HighScoresCanvas - Now that the canvas has completed repaint go ahead and fetch the scores: ") l_currentTimeMillis)) this (slot-value l_commonStrings 'f_RUN))
            (jm_executeUpdate_0 l_highScoresCanvas)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "HighScoreRunnable" "ARunnable")


(JR.classPackage "HighScoreRunnable" "org.allbinary.game.score.displayable")

