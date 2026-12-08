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

(defclass GameInitializedEvent (AllBinaryEventObject)
  ((f_resourceLoadingLevel :initform nil)
   (f_level :initform 0)))

    
(defun GameInitializedEvent.jnew_1 (l_anyType)
  (let ((this (make-instance 'GameInitializedEvent)))
    (GameInitializedEvent.jinit_1 this l_anyType)
    this))

(defun GameInitializedEvent.jinit_1 (this l_anyType)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this l_anyType)
    (setf (slot-value this 'f_resourceLoadingLevel) (slot-value (ResourceLoadingLevelFactory.jm_getInstance_0) 'f_LEVEL))
     nil)))
  this)

    
(unless (fboundp 'jm_setLevel_1) (cl-defgeneric jm_setLevel_1 (this p1)))
(cl-defmethod jm_setLevel_1 ((this GameInitializedEvent) l_level)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_level) l_level)
        (setf (JR.lexicalField this 'f_resourceLoadingLevel) (slot-value (ResourceLoadingLevelFactory.jm_getInstance_0) 'f_LEVEL)))))

    
(unless (fboundp 'jm_getLevel_0) (cl-defgeneric jm_getLevel_0 (this)))
(cl-defmethod jm_getLevel_0 ((this GameInitializedEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_level)))))

    
(unless (fboundp 'jm_setResourceLoadingLevel_1) (cl-defgeneric jm_setResourceLoadingLevel_1 (this p1)))
(cl-defmethod jm_setResourceLoadingLevel_1 ((this GameInitializedEvent) l_resourceLoadingLevel)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_resourceLoadingLevel) l_resourceLoadingLevel)
        (setf (JR.lexicalField this 'f_level) (jm_getLevel_0 (JR.lexicalField this 'f_resourceLoadingLevel))))))

    
(unless (fboundp 'jm_getResourceLoadingLevel_0) (cl-defgeneric jm_getResourceLoadingLevel_0 (this)))
(cl-defmethod jm_getResourceLoadingLevel_0 ((this GameInitializedEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_resourceLoadingLevel)))))
(JR.inheritStatics "GameInitializedEvent" "AllBinaryEventObject")


(JR.classPackage "GameInitializedEvent" "org.allbinary.game.configuration.event")

