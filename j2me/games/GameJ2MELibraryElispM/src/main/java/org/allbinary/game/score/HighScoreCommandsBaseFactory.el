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
;;;; package org.allbinary.game.score

(defclass HighScoreCommandsBaseFactory (JObject)
  ((f_logUtil :initform nil)
   (f_HIGH_SCORE_COMMANDS :initform nil)))

    
(defun HighScoreCommandsBaseFactory.jnew_1 (l_HIGH_SCORE_COMMANDS)
  (let ((this (make-instance 'HighScoreCommandsBaseFactory)))
    (HighScoreCommandsBaseFactory.jinit_1 this l_HIGH_SCORE_COMMANDS)
    this))

(defun HighScoreCommandsBaseFactory.jinit_1 (this l_HIGH_SCORE_COMMANDS)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_HIGH_SCORE_COMMANDS) l_HIGH_SCORE_COMMANDS)))
  this)

    
(unless (fboundp 'jm_isHighScoreCommand_1) (cl-defgeneric jm_isHighScoreCommand_1 (this p1)))
(cl-defmethod jm_isHighScoreCommand_1 ((this HighScoreCommandsBaseFactory) l_command)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (length (JR.lexicalField this 'f_HIGH_SCORE_COMMANDS)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (if (eq l_command (aref (JR.lexicalField this 'f_HIGH_SCORE_COMMANDS) l_index))
                (progn
                (cl-return-from jreturn t))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getIndex_1) (cl-defgeneric jm_getIndex_1 (this p1)))
(cl-defmethod jm_getIndex_1 ((this HighScoreCommandsBaseFactory) l_command)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (length (JR.lexicalField this 'f_HIGH_SCORE_COMMANDS)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (if (eq l_command (aref (JR.lexicalField this 'f_HIGH_SCORE_COMMANDS) l_index))
                (progn
                (cl-return-from jreturn l_index))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (JR.throw (JR.newException "Exception" "No Such Command")))))


(JR.classPackage "HighScoreCommandsBaseFactory" "org.allbinary.game.score")

