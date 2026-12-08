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
;;;; package org.allbinary.game.combat.destroy.event

(defclass DestroyedEvent (AllBinaryEventObject)
  ((f_allBinaryGameCanvas :initform nil)
   (f_allBinaryLayerInterface :initform nil)))

    
(defun DestroyedEvent.jnew_1 (l_combatGameCanvas)
  (let ((this (make-instance 'DestroyedEvent)))
    (DestroyedEvent.jinit_1 this l_combatGameCanvas)
    this))

(defun DestroyedEvent.jinit_1 (this l_combatGameCanvas)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this (DestroyedEventHandler.jm_getInstance_0))
    (setf (slot-value this 'f_allBinaryGameCanvas) (NullGameCanvas.jm_getInstance_0))
    (setf (slot-value this 'f_allBinaryLayerInterface) (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)) nil)
        (jm_setAllBinaryGameCanvas_1 this l_combatGameCanvas)))
  this)

    
(unless (fboundp 'jm_getAllBinaryGameCanvas_0) (cl-defgeneric jm_getAllBinaryGameCanvas_0 (this)))
(cl-defmethod jm_getAllBinaryGameCanvas_0 ((this DestroyedEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_allBinaryGameCanvas)))))

    
(unless (fboundp 'jm_getLayerInterface_0) (cl-defgeneric jm_getLayerInterface_0 (this)))
(cl-defmethod jm_getLayerInterface_0 ((this DestroyedEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_allBinaryLayerInterface)))))

    
(unless (fboundp 'jm_setAllBinaryGameCanvas_1) (cl-defgeneric jm_setAllBinaryGameCanvas_1 (this p1)))
(cl-defmethod jm_setAllBinaryGameCanvas_1 ((this DestroyedEvent) l_allBinaryGameCanvas)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_allBinaryGameCanvas) l_allBinaryGameCanvas))))

    
(unless (fboundp 'jm_setLayerInterfaceForCircularStaticPool_1) (cl-defgeneric jm_setLayerInterfaceForCircularStaticPool_1 (this p1)))
(cl-defmethod jm_setLayerInterfaceForCircularStaticPool_1 ((this DestroyedEvent) l_allBinaryLayerInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_allBinaryLayerInterface) l_allBinaryLayerInterface))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this DestroyedEvent))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.unescape "DestroyedEvent: \\n"))
        (jm_append_1 l_stringBuffer "AllBinaryLayerInterface: ")
        (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_allBinaryLayerInterface)))
        (jm_append_1 l_stringBuffer (JR.unescape "\\nAllBinaryGameCanvas: "))
        (jm_append_1 l_stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) (jm_getAllBinaryGameCanvas_0 this)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "DestroyedEvent" "AllBinaryEventObject")


(JR.classPackage "DestroyedEvent" "org.allbinary.game.combat.destroy.event")

