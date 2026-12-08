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

(defclass GraphicItemFactory (JObject)
  ((f_graphicItems :initform nil)
   (f_DEFAULT :initform nil)))

(defvar GraphicItemFactory.jcell_instance :jnone)
(defun GraphicItemFactory.jstatic_instance ()
  (when (eq GraphicItemFactory.jcell_instance :jnone) (setq GraphicItemFactory.jcell_instance nil) (setq GraphicItemFactory.jcell_instance (GraphicItemFactory.jnew_0)))
  GraphicItemFactory.jcell_instance)
(defun GraphicItemFactory.jset_instance (value) (setq GraphicItemFactory.jcell_instance value))
(gv-define-simple-setter GraphicItemFactory.jstatic_instance GraphicItemFactory.jset_instance)

    
(defun GraphicItemFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GraphicItemFactory.jstatic_instance)))))

    
(defun GraphicItemFactory.jnew_0 ()
  (let ((this (make-instance 'GraphicItemFactory)))
    (GraphicItemFactory.jinit_0 this)
    this))

(defun GraphicItemFactory.jinit_0 (this)
    
    (setf (slot-value this 'f_DEFAULT) (SelectionToolFactory.jnew_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_graphicItems) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 (JR.lexicalField this 'f_graphicItems) (LinesGraphicItem.jm_getStaticName_0) (LinesGraphicItemFactory.jnew_0))))
  this)

    
(JR.defmethod jm_getInstance_1 ((this GraphicItemFactory) l_itemName)
  (JR.overload (list
    (list (lambda ( l_itemName) 
  (let (l_graphicsItemInterfaceFactoryInterface)
    (cl-block jreturn
        (setf l_graphicsItemInterfaceFactoryInterface (jm_get_1 (JR.lexicalField this 'f_graphicItems) l_itemName))
        (if (null l_graphicsItemInterfaceFactoryInterface)
            (progn
            (setf l_graphicsItemInterfaceFactoryInterface (JR.lexicalField this 'f_DEFAULT))))
        (cl-return-from jreturn l_graphicsItemInterfaceFactoryInterface)))) (list "S"))
    (list (lambda ( l_graphicItemNodeList) 
  (let (l_numberOfItems l_graphicItemHashMap l_graphicItem l_index)
    (cl-block jreturn
        (setf l_numberOfItems (jm_size_0 l_graphicItemNodeList))
        (setf l_graphicItemHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (if (LOGGING.jm_contains_1 (LOGGING.jstatic_MENUEVENT))
            (progn
            nil))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_numberOfItems)
                (cl-block jcontinue
            (setf l_graphicItem (GraphicItemBuilder.jm_getInstance_1 (jm_get_1 l_graphicItemNodeList l_index)))
            (jm_put_2 l_graphicItemHashMap (jm_getTreeNode_0 l_graphicItem) l_graphicItem))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_graphicItemHashMap)))) (list "L:BasicArrayList"))) l_itemName))

    

(JR.classPackage "GraphicItemFactory" "org.allbinary.graphics.j2me.workarea.tools")

