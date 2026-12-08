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

(defclass ToolJPanel (JPanel)
  ((f_arcJButton :initform nil)
   (f_charJButton :initform nil)
   (f_colorJList :initform nil)
   (f_colorJPanel :initform nil)
   (f_dottedArcJButton :initform nil)
   (f_dottedFillArcJButton :initform nil)
   (f_dottedFillRectJButton :initform nil)
   (f_dottedFillRountRectJButton :initform nil)
   (f_dottedLineJButton :initform nil)
   (f_dottedRectButton :initform nil)
   (f_fillArcJButton :initform nil)
   (f_fillRectJButton :initform nil)
   (f_fillRoundRectJButton :initform nil)
   (f_imageJButton :initform nil)
   (f_lineJButton :initform nil)
   (f_rectJButton :initform nil)
   (f_roundRectJButton :initform nil)
   (f_stringJButton :initform nil)))

    
(defun ToolJPanel.jnew_0 ()
  (let ((this (make-instance 'ToolJPanel)))
    (ToolJPanel.jinit_0 this)
    this))

(defun ToolJPanel.jinit_0 (this)
  (JR.superInit "JPanel" 0 this)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_initComponents_0 this)))
  this)

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this ToolJPanel))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_lineJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_rectJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_arcJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_stringJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_charJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_roundRectJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_imageJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_fillArcJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_fillRectJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_fillRoundRectJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_dottedLineJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_dottedRectButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_dottedArcJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_dottedFillRectJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_dottedFillArcJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_dottedFillRountRectJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_colorJPanel) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_colorJList) (JList.jnew_0))
        (jm_setLayout_1 this (GridLayout.jnew_2 17 1))
        (jm_setFont_1 (JR.lexicalField this 'f_lineJButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_lineJButton) (LinesGraphicItem.jm_getStaticName_0))
        (jm_addMouseListener_1 (JR.lexicalField this 'f_lineJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_lineJButtonMouseClicked_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 this (JR.lexicalField this 'f_lineJButton))
        (jm_setFont_1 (JR.lexicalField this 'f_rectJButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_rectJButton) "Rect")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_rectJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_rectJButtonMouseClicked_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 this (JR.lexicalField this 'f_rectJButton))
        (jm_setFont_1 (JR.lexicalField this 'f_arcJButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_arcJButton) "Arc")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_arcJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_3))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_arcJButtonMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 this (JR.lexicalField this 'f_arcJButton))
        (jm_setFont_1 (JR.lexicalField this 'f_stringJButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_stringJButton) "String")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_stringJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_4))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_stringJButtonMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 this (JR.lexicalField this 'f_stringJButton))
        (jm_setFont_1 (JR.lexicalField this 'f_charJButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_charJButton) "Char")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_charJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_5))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_charJButtonMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 this (JR.lexicalField this 'f_charJButton))
        (jm_setFont_1 (JR.lexicalField this 'f_roundRectJButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_roundRectJButton) "Round Rect")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_roundRectJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_6))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_roundRectJButtonMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 this (JR.lexicalField this 'f_roundRectJButton))
        (jm_setFont_1 (JR.lexicalField this 'f_imageJButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_imageJButton) "Image")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_imageJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_7))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_imageJButtonMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 this (JR.lexicalField this 'f_imageJButton))
        (jm_setFont_1 (JR.lexicalField this 'f_fillArcJButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_fillArcJButton) "Fill Arc")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_fillArcJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_8))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_fillArcJButtonMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 this (JR.lexicalField this 'f_fillArcJButton))
        (jm_setFont_1 (JR.lexicalField this 'f_fillRectJButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_fillRectJButton) "Fill Rect")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_fillRectJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_9))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_fillRectJButtonMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 this (JR.lexicalField this 'f_fillRectJButton))
        (jm_setFont_1 (JR.lexicalField this 'f_fillRoundRectJButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_fillRoundRectJButton) "Fill Rnd Rect")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_fillRoundRectJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_10))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_fillRoundRectJButtonMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 this (JR.lexicalField this 'f_fillRoundRectJButton))
        (jm_setFont_1 (JR.lexicalField this 'f_dottedLineJButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_dottedLineJButton) "Dot Line")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_dottedLineJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_11))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_dottedLineJButtonMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 this (JR.lexicalField this 'f_dottedLineJButton))
        (jm_setFont_1 (JR.lexicalField this 'f_dottedRectButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_dottedRectButton) "Dot Rect")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_dottedRectButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_12))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_dottedRectButtonMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 this (JR.lexicalField this 'f_dottedRectButton))
        (jm_setFont_1 (JR.lexicalField this 'f_dottedArcJButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_dottedArcJButton) "Dot Arc")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_dottedArcJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_13))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_dottedArcJButtonMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 this (JR.lexicalField this 'f_dottedArcJButton))
        (jm_setFont_1 (JR.lexicalField this 'f_dottedFillRectJButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_dottedFillRectJButton) "Dot Fill Rect")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_dottedFillRectJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_14))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_dottedFillRectJButtonMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 this (JR.lexicalField this 'f_dottedFillRectJButton))
        (jm_setFont_1 (JR.lexicalField this 'f_dottedFillArcJButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_dottedFillArcJButton) "Dot Fill Arc")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_dottedFillArcJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_15))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_dottedFillArcJButtonMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 this (JR.lexicalField this 'f_dottedFillArcJButton))
        (jm_setFont_1 (JR.lexicalField this 'f_dottedFillRountRectJButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_dottedFillRountRectJButton) "Dot Fill Rnd Rect")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_dottedFillRountRectJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_16))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_dottedFillRountRectJButtonMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 this (JR.lexicalField this 'f_dottedFillRountRectJButton))
        (jm_setLayout_1 (JR.lexicalField this 'f_colorJPanel) (GridLayout.jnew_2 1 1))
        (jm_add_1 (JR.lexicalField this 'f_colorJPanel) (JR.lexicalField this 'f_colorJList))
        (jm_add_1 this (JR.lexicalField this 'f_colorJPanel)))))

    
(unless (fboundp 'jm_dottedFillRountRectJButtonMousePressed_1) (cl-defgeneric jm_dottedFillRountRectJButtonMousePressed_1 (this p1)))
(cl-defmethod jm_dottedFillRountRectJButtonMousePressed_1 ((this ToolJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setSelectedTool_1 (ToolFactory.jm_getInstance_0) (jm_getText_0 (JR.lexicalField this 'f_dottedFillRountRectJButton))))))

    
(unless (fboundp 'jm_dottedFillArcJButtonMousePressed_1) (cl-defgeneric jm_dottedFillArcJButtonMousePressed_1 (this p1)))
(cl-defmethod jm_dottedFillArcJButtonMousePressed_1 ((this ToolJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setSelectedTool_1 (ToolFactory.jm_getInstance_0) (jm_getText_0 (JR.lexicalField this 'f_dottedFillArcJButton))))))

    
(unless (fboundp 'jm_dottedFillRectJButtonMousePressed_1) (cl-defgeneric jm_dottedFillRectJButtonMousePressed_1 (this p1)))
(cl-defmethod jm_dottedFillRectJButtonMousePressed_1 ((this ToolJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setSelectedTool_1 (ToolFactory.jm_getInstance_0) (jm_getText_0 (JR.lexicalField this 'f_dottedFillRectJButton))))))

    
(unless (fboundp 'jm_dottedArcJButtonMousePressed_1) (cl-defgeneric jm_dottedArcJButtonMousePressed_1 (this p1)))
(cl-defmethod jm_dottedArcJButtonMousePressed_1 ((this ToolJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setSelectedTool_1 (ToolFactory.jm_getInstance_0) (jm_getText_0 (JR.lexicalField this 'f_dottedArcJButton))))))

    
(unless (fboundp 'jm_dottedRectButtonMousePressed_1) (cl-defgeneric jm_dottedRectButtonMousePressed_1 (this p1)))
(cl-defmethod jm_dottedRectButtonMousePressed_1 ((this ToolJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setSelectedTool_1 (ToolFactory.jm_getInstance_0) (jm_getText_0 (JR.lexicalField this 'f_dottedRectButton))))))

    
(unless (fboundp 'jm_dottedLineJButtonMousePressed_1) (cl-defgeneric jm_dottedLineJButtonMousePressed_1 (this p1)))
(cl-defmethod jm_dottedLineJButtonMousePressed_1 ((this ToolJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setSelectedTool_1 (ToolFactory.jm_getInstance_0) (jm_getText_0 (JR.lexicalField this 'f_dottedLineJButton))))))

    
(unless (fboundp 'jm_fillRoundRectJButtonMousePressed_1) (cl-defgeneric jm_fillRoundRectJButtonMousePressed_1 (this p1)))
(cl-defmethod jm_fillRoundRectJButtonMousePressed_1 ((this ToolJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setSelectedTool_1 (ToolFactory.jm_getInstance_0) (jm_getText_0 (JR.lexicalField this 'f_fillRoundRectJButton))))))

    
(unless (fboundp 'jm_fillRectJButtonMousePressed_1) (cl-defgeneric jm_fillRectJButtonMousePressed_1 (this p1)))
(cl-defmethod jm_fillRectJButtonMousePressed_1 ((this ToolJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setSelectedTool_1 (ToolFactory.jm_getInstance_0) (jm_getText_0 (JR.lexicalField this 'f_fillRectJButton))))))

    
(unless (fboundp 'jm_fillArcJButtonMousePressed_1) (cl-defgeneric jm_fillArcJButtonMousePressed_1 (this p1)))
(cl-defmethod jm_fillArcJButtonMousePressed_1 ((this ToolJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setSelectedTool_1 (ToolFactory.jm_getInstance_0) (jm_getText_0 (JR.lexicalField this 'f_fillArcJButton))))))

    
(unless (fboundp 'jm_imageJButtonMousePressed_1) (cl-defgeneric jm_imageJButtonMousePressed_1 (this p1)))
(cl-defmethod jm_imageJButtonMousePressed_1 ((this ToolJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setSelectedTool_1 (ToolFactory.jm_getInstance_0) (jm_getText_0 (JR.lexicalField this 'f_imageJButton))))))

    
(unless (fboundp 'jm_roundRectJButtonMousePressed_1) (cl-defgeneric jm_roundRectJButtonMousePressed_1 (this p1)))
(cl-defmethod jm_roundRectJButtonMousePressed_1 ((this ToolJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setSelectedTool_1 (ToolFactory.jm_getInstance_0) (jm_getText_0 (JR.lexicalField this 'f_roundRectJButton))))))

    
(unless (fboundp 'jm_charJButtonMousePressed_1) (cl-defgeneric jm_charJButtonMousePressed_1 (this p1)))
(cl-defmethod jm_charJButtonMousePressed_1 ((this ToolJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setSelectedTool_1 (ToolFactory.jm_getInstance_0) (jm_getText_0 (JR.lexicalField this 'f_charJButton))))))

    
(unless (fboundp 'jm_stringJButtonMousePressed_1) (cl-defgeneric jm_stringJButtonMousePressed_1 (this p1)))
(cl-defmethod jm_stringJButtonMousePressed_1 ((this ToolJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setSelectedTool_1 (ToolFactory.jm_getInstance_0) (jm_getText_0 (JR.lexicalField this 'f_stringJButton))))))

    
(unless (fboundp 'jm_arcJButtonMousePressed_1) (cl-defgeneric jm_arcJButtonMousePressed_1 (this p1)))
(cl-defmethod jm_arcJButtonMousePressed_1 ((this ToolJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setSelectedTool_1 (ToolFactory.jm_getInstance_0) (jm_getText_0 (JR.lexicalField this 'f_arcJButton))))))

    
(unless (fboundp 'jm_rectJButtonMouseClicked_1) (cl-defgeneric jm_rectJButtonMouseClicked_1 (this p1)))
(cl-defmethod jm_rectJButtonMouseClicked_1 ((this ToolJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setSelectedTool_1 (ToolFactory.jm_getInstance_0) (jm_getText_0 (JR.lexicalField this 'f_rectJButton))))))

    
(unless (fboundp 'jm_lineJButtonMouseClicked_1) (cl-defgeneric jm_lineJButtonMouseClicked_1 (this p1)))
(cl-defmethod jm_lineJButtonMouseClicked_1 ((this ToolJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setSelectedTool_1 (ToolFactory.jm_getInstance_0) (jm_getText_0 (JR.lexicalField this 'f_lineJButton))))))
(JR.inheritStatics "ToolJPanel" "JPanel")


(JR.classPackage "ToolJPanel" "org.allbinary.graphics.j2me.workarea.tools")

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_1 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mouseClicked_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_2 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mouseClicked_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_2) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_3 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_3) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_4 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_4) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_5 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_5) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_6 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_6) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_7 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_7) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_8 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_8) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_9 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_9) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_10 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_10) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_11 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_11) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_12 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_12) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_13 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_13) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_14 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_14) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_15 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_15) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_16 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_16) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

