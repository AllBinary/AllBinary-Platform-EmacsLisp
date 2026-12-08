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

(defclass GraphicItemBuilder (JObject)
  ())

    
(defun GraphicItemBuilder.jnew_0 ()
  (let ((this (make-instance 'GraphicItemBuilder)))
    (GraphicItemBuilder.jinit_0 this)
    this))

(defun GraphicItemBuilder.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun GraphicItemBuilder.jm_getInstance_1 (l_node)
  (let (l_graphicItemName)
    (cl-block jreturn
        (setf l_graphicItemName (jm_getNodeName_0 l_node))
        (if (= (JR.compareTo l_graphicItemName (slot-value (PointsDomUtil.jm_getInstance_0) 'f_LINES)) 0)
            (progn
            (cl-return-from jreturn (LinesGraphicItem.jnew_1 l_node)))
            (progn
            (JR.throw (JR.newException "Exception" (JR.concat "Graphic Item Does Not Exist: " l_graphicItemName))))))))


(JR.classPackage "GraphicItemBuilder" "org.allbinary.graphics.j2me.workarea.tools")

