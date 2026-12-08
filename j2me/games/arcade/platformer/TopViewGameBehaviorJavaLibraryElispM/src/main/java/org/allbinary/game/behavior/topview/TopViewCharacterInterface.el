;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.game.behavior.topview

(defclass TopViewCharacterInterface (JObject)
  ())

(defun TopViewCharacterInterface.jnew_0 ()
  (let ((this (make-instance 'TopViewCharacterInterface)))
    (TopViewCharacterInterface.jinit_0 this)
    this))

(defun TopViewCharacterInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_terrainMove_4) (cl-defgeneric jm_terrainMove_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_terrainMove_4 ((this TopViewCharacterInterface) l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_x l_y)
  (JR.throw (JR.newException "AbstractMethodError" "terrainMove")))

    
(unless (fboundp 'jm_terrainEvent_5) (cl-defgeneric jm_terrainEvent_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_terrainEvent_5 ((this TopViewCharacterInterface) l_x l_y l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_geographicMapCellPosition)
  (JR.throw (JR.newException "AbstractMethodError" "terrainEvent")))

    
(unless (fboundp 'jm_move_0) (cl-defgeneric jm_move_0 (this)))
(cl-defmethod jm_move_0 ((this TopViewCharacterInterface))
  (JR.throw (JR.newException "AbstractMethodError" "move")))

    
(unless (fboundp 'jm_upp_0) (cl-defgeneric jm_upp_0 (this)))
(cl-defmethod jm_upp_0 ((this TopViewCharacterInterface))
  (JR.throw (JR.newException "AbstractMethodError" "upp")))

    
(unless (fboundp 'jm_leftp_0) (cl-defgeneric jm_leftp_0 (this)))
(cl-defmethod jm_leftp_0 ((this TopViewCharacterInterface))
  (JR.throw (JR.newException "AbstractMethodError" "leftp")))

    
(unless (fboundp 'jm_rightp_0) (cl-defgeneric jm_rightp_0 (this)))
(cl-defmethod jm_rightp_0 ((this TopViewCharacterInterface))
  (JR.throw (JR.newException "AbstractMethodError" "rightp")))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this TopViewCharacterInterface))
  (JR.throw (JR.newException "AbstractMethodError" "reset")))


(JR.classPackage "TopViewCharacterInterface" "org.allbinary.game.behavior.topview")

