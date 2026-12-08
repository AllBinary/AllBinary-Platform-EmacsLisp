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

(defclass HighScoresInterface (JObject)
  ())

(defun HighScoresInterface.jnew_0 ()
  (let ((this (make-instance 'HighScoresInterface)))
    (HighScoresInterface.jinit_0 this)
    this))

(defun HighScoresInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getList_0) (cl-defgeneric jm_getList_0 (this)))
(cl-defmethod jm_getList_0 ((this HighScoresInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getList")))

    
(unless (fboundp 'jm_addHighScore_1) (cl-defgeneric jm_addHighScore_1 (this p1)))
(cl-defmethod jm_addHighScore_1 ((this HighScoresInterface) l_newHighScore)
  (JR.throw (JR.newException "AbstractMethodError" "addHighScore")))

    
(unless (fboundp 'jm_getTotal_0) (cl-defgeneric jm_getTotal_0 (this)))
(cl-defmethod jm_getTotal_0 ((this HighScoresInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTotal")))

    
(unless (fboundp 'jm_isBestScore_1) (cl-defgeneric jm_isBestScore_1 (this p1)))
(cl-defmethod jm_isBestScore_1 ((this HighScoresInterface) l_newHighScore)
  (JR.throw (JR.newException "AbstractMethodError" "isBestScore")))


(JR.classPackage "HighScoresInterface" "org.allbinary.game.score")

