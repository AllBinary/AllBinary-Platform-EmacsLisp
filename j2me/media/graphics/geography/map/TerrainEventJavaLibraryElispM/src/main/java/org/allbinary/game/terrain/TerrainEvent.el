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
;;;; package org.allbinary.game.terrain

(defclass TerrainEvent (AllBinaryEventObject)
  ((f_basicTerrainInfo :initform nil)))

    
(defun TerrainEvent.jnew_1 (l_basicTerrainInfo)
  (let ((this (make-instance 'TerrainEvent)))
    (TerrainEvent.jinit_1 this l_basicTerrainInfo)
    this))

(defun TerrainEvent.jinit_1 (this l_basicTerrainInfo)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this l_basicTerrainInfo)
    (setf (slot-value this 'f_basicTerrainInfo) (BasicTerrainInfo.jstatic_NULL_BASIC_TERRAIN_INFO)) nil)
        (jm_setBasicTerrainInfo_1 this (JR.lexicalField this 'f_basicTerrainInfo))))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this TerrainEvent))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.unescape "TerrainEvent: \\n"))
        (jm_append_1 l_stringBuffer "LayerInterface: ")
        (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_basicTerrainInfo)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getBasicTerrainInfo_0) (cl-defgeneric jm_getBasicTerrainInfo_0 (this)))
(cl-defmethod jm_getBasicTerrainInfo_0 ((this TerrainEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basicTerrainInfo)))))

    
(unless (fboundp 'jm_setBasicTerrainInfo_1) (cl-defgeneric jm_setBasicTerrainInfo_1 (this p1)))
(cl-defmethod jm_setBasicTerrainInfo_1 ((this TerrainEvent) l_basicTerrainInfo)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicTerrainInfo) l_basicTerrainInfo))))

    
(unless (fboundp 'jm_setBasicTerrainInfoForCircularStaticPool_1) (cl-defgeneric jm_setBasicTerrainInfoForCircularStaticPool_1 (this p1)))
(cl-defmethod jm_setBasicTerrainInfoForCircularStaticPool_1 ((this TerrainEvent) l_basicTerrainInfo)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicTerrainInfo) l_basicTerrainInfo))))
(JR.inheritStatics "TerrainEvent" "AllBinaryEventObject")


(JR.classPackage "TerrainEvent" "org.allbinary.game.terrain")

