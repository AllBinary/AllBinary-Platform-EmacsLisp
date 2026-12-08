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

(defclass HighScoresHelper (HighScoresHelperBase)
  ((f_circularIndexUtil :initform nil)
   (f_lastIndex :initform 0)))

(defun HighScoresHelper.jnew_0 ()
  (let ((this (make-instance 'HighScoresHelper)))
    (HighScoresHelper.jinit_0 this)
    this))

(defun HighScoresHelper.jinit_0 (this)
  (JR.superInit "HighScoresHelperBase" 0 this)
    (setf (slot-value this 'f_circularIndexUtil) (CircularIndexUtil.jm_createInstanceAt_2 0 0))
    (setf (slot-value this 'f_lastIndex) (JR.i32 (- 1)))
  this)

    
(unless (fboundp 'jm_setHighScoresArray_1) (cl-defgeneric jm_setHighScoresArray_1 (this p1)))
(cl-defmethod jm_setHighScoresArray_1 ((this HighScoresHelper) l_highScoresArrayP)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote HighScoresHelperBase) (function jm_setHighScoresArray_1) this l_highScoresArrayP)
        (jm_setSize_1 (JR.lexicalField this 'f_circularIndexUtil) (length (JR.lexicalField this 'f_highScoresArrayP))))))

    
(unless (fboundp 'jm_getNextHighScores_0) (cl-defgeneric jm_getNextHighScores_0 (this)))
(cl-defmethod jm_getNextHighScores_0 ((this HighScoresHelper))
  (let (l_highScores l_index)
    (cl-block jreturn
        (setf l_highScores (aref (JR.lexicalField this 'f_highScoresArrayP) (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))))
        (setf l_index 0)
        (cl-block jbreak (while (and (or (< (jm_getTotal_0 l_highScores) 1) (= (JR.lexicalField this 'f_lastIndex) (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil)))) (< l_index (length (JR.lexicalField this 'f_highScoresArrayP))))
                (cl-block jcontinue
            (jm_next_0 (JR.lexicalField this 'f_circularIndexUtil))
            (setf l_highScores (aref (JR.lexicalField this 'f_highScoresArrayP) (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))))
            (setf l_index (JR.i32 (+ l_index 1))))))
        (setf (JR.lexicalField this 'f_lastIndex) (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil)))
        (cl-return-from jreturn l_highScores))))

    
(unless (fboundp 'jm_isAnyHighScores_0) (cl-defgeneric jm_isAnyHighScores_0 (this)))
(cl-defmethod jm_isAnyHighScores_0 ((this HighScoresHelper))
  (let (l_anyScores l_highScores l_index)
    (cl-block jreturn
        (if (< (length (JR.lexicalField this 'f_highScoresArrayP)) 1)
            (progn
            (cl-return-from jreturn nil)))
        (setf l_anyScores nil)
        (setf l_highScores nil)
        (progn
            (setf l_index (JR.i32 (- (length (JR.lexicalField this 'f_highScoresArrayP)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_highScores (aref (JR.lexicalField this 'f_highScoresArrayP) l_index))
            (if (> (jm_getTotal_0 l_highScores) 0)
                (progn
                (setf l_anyScores t))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (cl-return-from jreturn l_anyScores))))
(JR.inheritStatics "HighScoresHelper" "HighScoresHelperBase")


(JR.classPackage "HighScoresHelper" "org.allbinary.game.score")

