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
;;;; package org.allbinary.game.configuration.event

(defclass GameFeatureEvent (AllBinaryEventObject)
  ((f_whatChanged :initform nil)))

    
(defun GameFeatureEvent.jnew_2 (l_anyType l_whatChanged)
  (let ((this (make-instance 'GameFeatureEvent)))
    (GameFeatureEvent.jinit_2 this l_anyType l_whatChanged)
    this))

(defun GameFeatureEvent.jinit_2 (this l_anyType l_whatChanged)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this l_anyType)
     nil)
        (setf (JR.lexicalField this 'f_whatChanged) l_whatChanged)))
  this)

    
(unless (fboundp 'jm_getWhatChanged_0) (cl-defgeneric jm_getWhatChanged_0 (this)))
(cl-defmethod jm_getWhatChanged_0 ((this GameFeatureEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_whatChanged)))))

    
(unless (fboundp 'jm_getGameOption_0) (cl-defgeneric jm_getGameOption_0 (this)))
(cl-defmethod jm_getGameOption_0 ((this GameFeatureEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSource_0 this)))))
(JR.inheritStatics "GameFeatureEvent" "AllBinaryEventObject")


(JR.classPackage "GameFeatureEvent" "org.allbinary.game.configuration.event")

