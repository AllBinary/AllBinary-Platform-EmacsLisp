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

(defclass HighScoresHelper2 (HighScoresHelperBase)
  ((f_circularIndexUtil :initform nil)
   (f_selectedHighScores :initform nil)))

(defun HighScoresHelper2.jnew_0 ()
  (let ((this (make-instance 'HighScoresHelper2)))
    (HighScoresHelper2.jinit_0 this)
    this))

(defun HighScoresHelper2.jinit_0 (this)
  (JR.superInit "HighScoresHelperBase" 0 this)
    (setf (slot-value this 'f_circularIndexUtil) (CircularIndexUtil.jm_createInstanceAt_2 0 0))
    (setf (slot-value this 'f_selectedHighScores) (NullHighScoresSingletonFactory.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_setSelectedHighScores_1) (cl-defgeneric jm_setSelectedHighScores_1 (this p1)))
(cl-defmethod jm_setSelectedHighScores_1 ((this HighScoresHelper2) l_selectedHighScores)
  (if (or (and l_selectedHighScores (with-no-warnings (cl-next-method-p)) (cl-find-class 'HighScores) (not (JR.instanceOf l_selectedHighScores 'HighScores)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_selectedHighScores) l_selectedHighScores)))))

    
(unless (fboundp 'jm_getSelectedHighScores_0) (cl-defgeneric jm_getSelectedHighScores_0 (this)))
(cl-defmethod jm_getSelectedHighScores_0 ((this HighScoresHelper2))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_selectedHighScores)))))

    
(unless (fboundp 'jm_setHighScoresArray_1) (cl-defgeneric jm_setHighScoresArray_1 (this p1)))
(cl-defmethod jm_setHighScoresArray_1 ((this HighScoresHelper2) l_highScoresArrayP)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote HighScoresHelperBase) (function jm_setHighScoresArray_1) this l_highScoresArrayP)
        (jm_setSize_1 (JR.lexicalField this 'f_circularIndexUtil) (length (JR.lexicalField this 'f_highScoresArrayP)))
        (jm_selectHighScores_0 this))))

    
(unless (fboundp 'jm_selectHighScores_0) (cl-defgeneric jm_selectHighScores_0 (this)))
(cl-defmethod jm_selectHighScores_0 ((this HighScoresHelper2))
  (let (l_highScores l_index)
    (cl-block jreturn
        (if (= (length (JR.lexicalField this 'f_highScoresArrayP)) 0)
            (progn
            (jm_setSelectedHighScores_1 this (NullHighScoresSingletonFactory.jm_getInstance_0))
            (cl-return-from jreturn)))
        (jm_next_0 (JR.lexicalField this 'f_circularIndexUtil))
        (setf l_highScores (aref (JR.lexicalField this 'f_highScoresArrayP) (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))))
        (setf l_index 0)
        (cl-block jbreak (while (and (< (jm_getTotal_0 l_highScores) 1) (< l_index (length (JR.lexicalField this 'f_highScoresArrayP))))
                (cl-block jcontinue
            (setf l_highScores (aref (JR.lexicalField this 'f_highScoresArrayP) (jm_next_0 (JR.lexicalField this 'f_circularIndexUtil))))
            (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_setSelectedHighScores_1 this l_highScores))))
(JR.inheritStatics "HighScoresHelper2" "HighScoresHelperBase")


(JR.classPackage "HighScoresHelper2" "org.allbinary.game.score")

