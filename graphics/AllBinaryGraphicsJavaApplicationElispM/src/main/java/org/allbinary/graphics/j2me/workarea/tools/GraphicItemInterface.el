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
;;;; package org.allbinary.graphics.j2me.workarea.tools

(defclass GraphicItemInterface (JObject)
  ())

(defun GraphicItemInterface.jnew_0 ()
  (let ((this (make-instance 'GraphicItemInterface)))
    (GraphicItemInterface.jinit_0 this)
    this))

(defun GraphicItemInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this GraphicItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getName")))

    
(unless (fboundp 'jm_setColor_1) (cl-defgeneric jm_setColor_1 (this p1)))
(cl-defmethod jm_setColor_1 ((this GraphicItemInterface) l_color)
  (JR.throw (JR.newException "AbstractMethodError" "setColor")))

    
(unless (fboundp 'jm_getTreeNode_0) (cl-defgeneric jm_getTreeNode_0 (this)))
(cl-defmethod jm_getTreeNode_0 ((this GraphicItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTreeNode")))

    
(unless (fboundp 'jm_getPointsInterface_0) (cl-defgeneric jm_getPointsInterface_0 (this)))
(cl-defmethod jm_getPointsInterface_0 ((this GraphicItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPointsInterface")))

    
(unless (fboundp 'jm_setPointsInterface_1) (cl-defgeneric jm_setPointsInterface_1 (this p1)))
(cl-defmethod jm_setPointsInterface_1 ((this GraphicItemInterface) l_points)
  (JR.throw (JR.newException "AbstractMethodError" "setPointsInterface")))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this GraphicItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isValid")))

    
(unless (fboundp 'jm_isActive_0) (cl-defgeneric jm_isActive_0 (this)))
(cl-defmethod jm_isActive_0 ((this GraphicItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isActive")))

    
(unless (fboundp 'jm_deactivate_0) (cl-defgeneric jm_deactivate_0 (this)))
(cl-defmethod jm_deactivate_0 ((this GraphicItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "deactivate")))

    
(unless (fboundp 'jm_activate_0) (cl-defgeneric jm_activate_0 (this)))
(cl-defmethod jm_activate_0 ((this GraphicItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "activate")))

    
(unless (fboundp 'jm_setFulcrumPoint_1) (cl-defgeneric jm_setFulcrumPoint_1 (this p1)))
(cl-defmethod jm_setFulcrumPoint_1 ((this GraphicItemInterface) l_point)
  (JR.throw (JR.newException "AbstractMethodError" "setFulcrumPoint")))

    
(unless (fboundp 'jm_translate_2) (cl-defgeneric jm_translate_2 (this p1 p2)))
(cl-defmethod jm_translate_2 ((this GraphicItemInterface) l_x l_y)
  (JR.throw (JR.newException "AbstractMethodError" "translate")))

    
(unless (fboundp 'jm_setRotate_1) (cl-defgeneric jm_setRotate_1 (this p1)))
(cl-defmethod jm_setRotate_1 ((this GraphicItemInterface) l_theta)
  (JR.throw (JR.newException "AbstractMethodError" "setRotate")))

    
(unless (fboundp 'jm_addRotate_1) (cl-defgeneric jm_addRotate_1 (this p1)))
(cl-defmethod jm_addRotate_1 ((this GraphicItemInterface) l_theta)
  (JR.throw (JR.newException "AbstractMethodError" "addRotate")))

    
(unless (fboundp 'jm_setAngle_1) (cl-defgeneric jm_setAngle_1 (this p1)))
(cl-defmethod jm_setAngle_1 ((this GraphicItemInterface) l_angle)
  (JR.throw (JR.newException "AbstractMethodError" "setAngle")))

    
(unless (fboundp 'jm_addAngle_1) (cl-defgeneric jm_addAngle_1 (this p1)))
(cl-defmethod jm_addAngle_1 ((this GraphicItemInterface) l_angle)
  (JR.throw (JR.newException "AbstractMethodError" "addAngle")))

    
(unless (fboundp 'jm_getAngle_0) (cl-defgeneric jm_getAngle_0 (this)))
(cl-defmethod jm_getAngle_0 ((this GraphicItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getAngle")))

    
(unless (fboundp 'jm_paint_5) (cl-defgeneric jm_paint_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_paint_5 ((this GraphicItemInterface) l_g l_canvasAngle l_dimension l_x l_y)
  (JR.throw (JR.newException "AbstractMethodError" "paint")))

    
(unless (fboundp 'jm_toDom_1) (cl-defgeneric jm_toDom_1 (this p1)))
(cl-defmethod jm_toDom_1 ((this GraphicItemInterface) l_canvasDom)
  (JR.throw (JR.newException "AbstractMethodError" "toDom")))

    
(unless (fboundp 'jm_removePoint_0) (cl-defgeneric jm_removePoint_0 (this)))
(cl-defmethod jm_removePoint_0 ((this GraphicItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "removePoint")))

    
(unless (fboundp 'jm_addPoint_1) (cl-defgeneric jm_addPoint_1 (this p1)))
(cl-defmethod jm_addPoint_1 ((this GraphicItemInterface) l_point)
  (JR.throw (JR.newException "AbstractMethodError" "addPoint")))

    
(unless (fboundp 'jm_mouseClicked_3) (cl-defgeneric jm_mouseClicked_3 (this p1 p2 p3)))
(cl-defmethod jm_mouseClicked_3 ((this GraphicItemInterface) l_mouseEvent l_xPixelsPerCell l_yPixelsPerCell)
  (JR.throw (JR.newException "AbstractMethodError" "mouseClicked")))

    
(unless (fboundp 'jm_mouseEntered_1) (cl-defgeneric jm_mouseEntered_1 (this p1)))
(cl-defmethod jm_mouseEntered_1 ((this GraphicItemInterface) l_mouseEvent)
  (JR.throw (JR.newException "AbstractMethodError" "mouseEntered")))

    
(unless (fboundp 'jm_mouseExited_1) (cl-defgeneric jm_mouseExited_1 (this p1)))
(cl-defmethod jm_mouseExited_1 ((this GraphicItemInterface) l_mouseEvent)
  (JR.throw (JR.newException "AbstractMethodError" "mouseExited")))

    
(unless (fboundp 'jm_mousePressed_3) (cl-defgeneric jm_mousePressed_3 (this p1 p2 p3)))
(cl-defmethod jm_mousePressed_3 ((this GraphicItemInterface) l_mouseEvent l_xPixelsPerCell l_yPixelsPerCell)
  (JR.throw (JR.newException "AbstractMethodError" "mousePressed")))

    
(unless (fboundp 'jm_mouseReleased_3) (cl-defgeneric jm_mouseReleased_3 (this p1 p2 p3)))
(cl-defmethod jm_mouseReleased_3 ((this GraphicItemInterface) l_mouseEvent l_xPixelsPerCell l_yPixelsPerCell)
  (JR.throw (JR.newException "AbstractMethodError" "mouseReleased")))

    
(unless (fboundp 'jm_mouseDragged_3) (cl-defgeneric jm_mouseDragged_3 (this p1 p2 p3)))
(cl-defmethod jm_mouseDragged_3 ((this GraphicItemInterface) l_mouseEvent l_xPixelsPerCell l_yPixelsPerCell)
  (JR.throw (JR.newException "AbstractMethodError" "mouseDragged")))

    
(unless (fboundp 'jm_mouseMoved_3) (cl-defgeneric jm_mouseMoved_3 (this p1 p2 p3)))
(cl-defmethod jm_mouseMoved_3 ((this GraphicItemInterface) l_mouseEvent l_xPixelsPerCell l_yPixelsPerCell)
  (JR.throw (JR.newException "AbstractMethodError" "mouseMoved")))

    
(unless (fboundp 'jm_keyPressed_1) (cl-defgeneric jm_keyPressed_1 (this p1)))
(cl-defmethod jm_keyPressed_1 ((this GraphicItemInterface) l_keyEvent)
  (JR.throw (JR.newException "AbstractMethodError" "keyPressed")))

    
(unless (fboundp 'jm_keyReleased_1) (cl-defgeneric jm_keyReleased_1 (this p1)))
(cl-defmethod jm_keyReleased_1 ((this GraphicItemInterface) l_keyEvent)
  (JR.throw (JR.newException "AbstractMethodError" "keyReleased")))

    
(unless (fboundp 'jm_keyTyped_1) (cl-defgeneric jm_keyTyped_1 (this p1)))
(cl-defmethod jm_keyTyped_1 ((this GraphicItemInterface) l_keyEvent)
  (JR.throw (JR.newException "AbstractMethodError" "keyTyped")))

    
(unless (fboundp 'jm_duplicate_0) (cl-defgeneric jm_duplicate_0 (this)))
(cl-defmethod jm_duplicate_0 ((this GraphicItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "duplicate")))


(JR.classPackage "GraphicItemInterface" "org.allbinary.graphics.j2me.workarea.tools")

