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

(defclass HighScores (JObject)
  ((f_orderedHighScoresList :initform nil)
   (f_name :initform nil)
   (f_heading :initform nil)
   (f_columnOneHeading :initform nil)
   (f_columnTwoHeading :initform nil)))

(JR.registerInterfaces (quote HighScores) (quote (HighScoresInterface )))

    
(defun HighScores.jnew_3 (l_name l_heading l_columnTwoHeading)
  (let ((this (make-instance 'HighScores)))
    (HighScores.jinit_3 this l_name l_heading l_columnTwoHeading)
    this))

(defun HighScores.jinit_3 (this l_name l_heading l_columnTwoHeading)
    (setf (slot-value this 'f_orderedHighScoresList) (BasicArrayListD.jnew_0))
    
    
    (setf (slot-value this 'f_columnOneHeading) "Name")
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_heading) l_heading)
        (setf (JR.lexicalField this 'f_columnTwoHeading) l_columnTwoHeading)))
  this)

    
(unless (fboundp 'jm_setList_1) (cl-defgeneric jm_setList_1 (this p1)))
(cl-defmethod jm_setList_1 ((this HighScores) l_orderedHighScoresList)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_orderedHighScoresList) l_orderedHighScoresList))))

    
(unless (fboundp 'jm_getList_0) (cl-defgeneric jm_getList_0 (this)))
(cl-defmethod jm_getList_0 ((this HighScores))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_orderedHighScoresList)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this HighScores))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_getTotal_0) (cl-defgeneric jm_getTotal_0 (this)))
(cl-defmethod jm_getTotal_0 ((this HighScores))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_size_0 (jm_getList_0 this))))))

    
(unless (fboundp 'jm_addHighScore_1) (cl-defgeneric jm_addHighScore_1 (this p1)))
(cl-defmethod jm_addHighScore_1 ((this HighScores) l_newHighScore)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_orderedHighScoresList) l_newHighScore))))

    
(unless (fboundp 'jm_getHeading_0) (cl-defgeneric jm_getHeading_0 (this)))
(cl-defmethod jm_getHeading_0 ((this HighScores))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_heading)))))

    
(unless (fboundp 'jm_getColumnOneHeading_0) (cl-defgeneric jm_getColumnOneHeading_0 (this)))
(cl-defmethod jm_getColumnOneHeading_0 ((this HighScores))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_columnOneHeading)))))

    
(unless (fboundp 'jm_getColumnTwoHeading_0) (cl-defgeneric jm_getColumnTwoHeading_0 (this)))
(cl-defmethod jm_getColumnTwoHeading_0 ((this HighScores))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_columnTwoHeading)))))

    
(unless (fboundp 'jm_isBestScore_1) (cl-defgeneric jm_isBestScore_1 (this p1)))
(cl-defmethod jm_isBestScore_1 ((this HighScores) l_newHighScore)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this HighScores))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "HighScores: ")
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_heading))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value (CommonLabels.jm_getInstance_0) 'f_TOTAL_LABEL))
        (jm_appendint_1 l_stringBuffer (jm_size_0 (JR.lexicalField this 'f_orderedHighScoresList)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "HighScores" "HighScoresInterface")


(JR.classPackage "HighScores" "org.allbinary.game.score")

