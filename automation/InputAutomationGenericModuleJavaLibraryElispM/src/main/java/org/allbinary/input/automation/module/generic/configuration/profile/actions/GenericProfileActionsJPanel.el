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
;;;; package org.allbinary.input.automation.module.generic.configuration.profile.actions

(defclass GenericProfileActionsJPanel (JPanel)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_genericProfileActions :initform nil)
   (f_genericProfileActionJPanel :initform nil)
   (f_blankGenericProfileActionJPanel :initform nil)
   (f_deleteActionJButton :initform nil)
   (f_genericProfileActionsJList :initform nil)
   (f_genericProfileActionsJPanel :initform nil)
   (f_genericProfileActionsJScrollPane :initform nil)
   (f_newActionJButton :initform nil)
   (f_newProfileActionJDialog :initform nil)
   (f_newProfileActionJLabel :initform nil)
   (f_newProfileActionJTextField :initform nil)
   (f_okNewProfileActionJButton :initform nil)
   (f_saveJButton :initform nil)))

    
(defun GenericProfileActionsJPanel.jnew_0 ()
  (let ((this (make-instance 'GenericProfileActionsJPanel)))
    (GenericProfileActionsJPanel.jinit_0 this)
    this))

(defun GenericProfileActionsJPanel.jinit_0 (this)
  (JR.superInit "JPanel" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_initComponents_0 this)))
  this)

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this GenericProfileActionsJPanel))
  (let (l_newProfileActionJDialogLayout l_blankGenericProfileActionJPanelLayout l_genericProfileActionsJPanelLayout l_layout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_newProfileActionJDialog) (JDialog.jnew_0))
        (setf (JR.lexicalField this 'f_newProfileActionJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_okNewProfileActionJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_newProfileActionJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_genericProfileActionsJPanel) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_genericProfileActionsJScrollPane) (JScrollPane.jnew_0))
        (setf (JR.lexicalField this 'f_genericProfileActionsJList) (JList.jnew_0))
        (setf (JR.lexicalField this 'f_newActionJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_deleteActionJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_saveJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_blankGenericProfileActionJPanel) (JPanel.jnew_0))
        (jm_setMinimumSize_1 (JR.lexicalField this 'f_newProfileActionJDialog) (Dimension.jnew_2 250 150))
        (jm_setResizable_1 (JR.lexicalField this 'f_newProfileActionJDialog) nil)
        (jm_setText_1 (JR.lexicalField this 'f_newProfileActionJLabel) "New Action Name")
        (jm_setText_1 (JR.lexicalField this 'f_okNewProfileActionJButton) "Ok")
        (jm_addActionListener_1 (JR.lexicalField this 'f_okNewProfileActionJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_okNewProfileActionJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (setf l_newProfileActionJDialogLayout (GroupLayout.jnew_1 (jm_getContentPane_0 (JR.lexicalField this 'f_newProfileActionJDialog))))
        (jm_setLayout_1 (jm_getContentPane_0 (JR.lexicalField this 'f_newProfileActionJDialog)) l_newProfileActionJDialogLayout)
        (jm_setHorizontalGroup_1 l_newProfileActionJDialogLayout (jm_addGroup_1 (jm_createParallelGroup_1 l_newProfileActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_2 (jm_addGroup_1 (jm_createSequentialGroup_0 l_newProfileActionJDialogLayout) (jm_addGroup_1 (jm_addGroup_1 (jm_addGroup_1 (jm_createParallelGroup_1 l_newProfileActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_1 (jm_addGap_3 (jm_createSequentialGroup_0 l_newProfileActionJDialogLayout) 93 93 93) (JR.lexicalField this 'f_okNewProfileActionJButton))) (jm_addComponent_1 (jm_addGap_3 (jm_createSequentialGroup_0 l_newProfileActionJDialogLayout) 75 75 75) (JR.lexicalField this 'f_newProfileActionJLabel))) (jm_addComponent_4 (jm_addGap_3 (jm_createSequentialGroup_0 l_newProfileActionJDialogLayout) 29 29 29) (JR.lexicalField this 'f_newProfileActionJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) 178 (GroupLayout.jstatic_PREFERRED_SIZE)))) 34 (Short.jstatic_MAX_VALUE))))
        (jm_setVerticalGroup_1 l_newProfileActionJDialogLayout (jm_addGroup_2 (jm_createParallelGroup_1 l_newProfileActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (jm_addContainerGap_0 (jm_addComponent_1 (jm_addPreferredGap_3 (jm_addComponent_4 (jm_addGap_3 (jm_addComponent_1 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_newProfileActionJDialogLayout)) (JR.lexicalField this 'f_newProfileActionJLabel)) 21 21 21) (JR.lexicalField this 'f_newProfileActionJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED) 20 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_okNewProfileActionJButton)))))
        (jm_setPreferredSize_1 (JR.lexicalField this 'f_genericProfileActionsJPanel) (Dimension.jnew_2 10000 10000))
        (jm_addListSelectionListener_1 (JR.lexicalField this 'f_genericProfileActionsJList) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_genericProfileActionsJListValueChanged_1 this l_evt)))))) (JR.superInit "ListSelectionListener" 0 janon ) janon))
        (jm_setViewportView_1 (JR.lexicalField this 'f_genericProfileActionsJScrollPane) (JR.lexicalField this 'f_genericProfileActionsJList))
        (jm_setText_1 (JR.lexicalField this 'f_newActionJButton) "New")
        (jm_addActionListener_1 (JR.lexicalField this 'f_newActionJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_3))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_newActionJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_deleteActionJButton) "Delete")
        (jm_addActionListener_1 (JR.lexicalField this 'f_deleteActionJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_4))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_deleteActionJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_saveJButton) "Save")
        (jm_addActionListener_1 (JR.lexicalField this 'f_saveJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_5))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_saveJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setMinimumSize_1 (JR.lexicalField this 'f_blankGenericProfileActionJPanel) (Dimension.jnew_2 500 300))
        (setf l_blankGenericProfileActionJPanelLayout (GroupLayout.jnew_1 (JR.lexicalField this 'f_blankGenericProfileActionJPanel)))
        (jm_setLayout_1 (JR.lexicalField this 'f_blankGenericProfileActionJPanel) l_blankGenericProfileActionJPanelLayout)
        (jm_setHorizontalGroup_1 l_blankGenericProfileActionJPanelLayout (jm_addGap_3 (jm_createParallelGroup_1 l_blankGenericProfileActionJPanelLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) 0 500 (Short.jstatic_MAX_VALUE)))
        (jm_setVerticalGroup_1 l_blankGenericProfileActionJPanelLayout (jm_addGap_3 (jm_createParallelGroup_1 l_blankGenericProfileActionJPanelLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) 0 296 (Short.jstatic_MAX_VALUE)))
        (setf l_genericProfileActionsJPanelLayout (GroupLayout.jnew_1 (JR.lexicalField this 'f_genericProfileActionsJPanel)))
        (jm_setLayout_1 (JR.lexicalField this 'f_genericProfileActionsJPanel) l_genericProfileActionsJPanelLayout)
        (jm_setHorizontalGroup_1 l_genericProfileActionsJPanelLayout (jm_addGroup_1 (jm_addGroup_1 (jm_createParallelGroup_1 l_genericProfileActionsJPanelLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_createSequentialGroup_0 l_genericProfileActionsJPanelLayout) (JR.lexicalField this 'f_genericProfileActionsJScrollPane) (GroupLayout.jstatic_PREFERRED_SIZE) 95 (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_blankGenericProfileActionJPanel) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))) (jm_addContainerGap_0 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_createSequentialGroup_0 l_genericProfileActionsJPanelLayout) (JR.lexicalField this 'f_newActionJButton)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_deleteActionJButton)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_saveJButton)))))
        (jm_setVerticalGroup_1 l_genericProfileActionsJPanelLayout (jm_addGroup_1 (jm_createParallelGroup_1 l_genericProfileActionsJPanelLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_2 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_createSequentialGroup_0 l_genericProfileActionsJPanelLayout) (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_genericProfileActionsJPanelLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_newActionJButton)) (JR.lexicalField this 'f_deleteActionJButton)) (JR.lexicalField this 'f_saveJButton))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_4 (jm_addComponent_4 (jm_createParallelGroup_2 l_genericProfileActionsJPanelLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) nil) (JR.lexicalField this 'f_blankGenericProfileActionJPanel) 0 296 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_genericProfileActionsJScrollPane) (GroupLayout.jstatic_DEFAULT_SIZE) 296 (Short.jstatic_MAX_VALUE))) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))))
        (setf l_layout (GroupLayout.jnew_1 this))
        (jm_setLayout_1 this l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_2 (jm_addComponent_4 (jm_createSequentialGroup_0 l_layout) (JR.lexicalField this 'f_genericProfileActionsJPanel) (GroupLayout.jstatic_PREFERRED_SIZE) 596 (GroupLayout.jstatic_PREFERRED_SIZE)) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))))
        (jm_setVerticalGroup_1 l_layout (jm_addComponent_4 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_genericProfileActionsJPanel) (GroupLayout.jstatic_PREFERRED_SIZE) 336 (GroupLayout.jstatic_PREFERRED_SIZE))))))

    
(unless (fboundp 'jm_setModel_0) (cl-defgeneric jm_setModel_0 (this)))
(cl-defmethod jm_setModel_0 ((this GenericProfileActionsJPanel))
  (let (l_defaultListModelHelper)
    (cl-block jreturn
        (setf l_defaultListModelHelper (jm_getDefaultListModelHelper_0 (jm_getGenericProfileActions_0 this)))
        (if (> (jm_getSize_0 (jm_getListModel_0 l_defaultListModelHelper)) 0)
            (progn
            (jm_setModel_1 (JR.lexicalField this 'f_genericProfileActionsJList) (jm_getListModel_0 l_defaultListModelHelper)))))))

    
(unless (fboundp 'jm_saveJButtonActionPerformed_1) (cl-defgeneric jm_saveJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_saveJButtonActionPerformed_1 ((this GenericProfileActionsJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_save_0 (jm_getGenericProfileActions_0 this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "saveJButtonActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_updateProfileActionUI_1) (cl-defgeneric jm_updateProfileActionUI_1 (this p1)))
(cl-defmethod jm_updateProfileActionUI_1 ((this GenericProfileActionsJPanel) l_profileActionNameString)
  (let (l_genericProfileAction l_layout)
    (cl-block jreturn
        (jm_removeAll_0 (JR.lexicalField this 'f_blankGenericProfileActionJPanel))
        (if (not (null l_profileActionNameString))
            (progn
            (setf l_genericProfileAction (jm_getAction_1 (jm_getGenericProfileActions_0 this) l_profileActionNameString))
            (jm_setGenericProfileActionJPanel_1 this (GenericProfileActionJPanel.jnew_0))
            (jm_setGenericProfileAction_1 (jm_getGenericProfileActionJPanel_0 this) l_genericProfileAction)
            (jm_updateProfileActionUI_0 (jm_getGenericProfileActionJPanel_0 this))
            (setf l_layout (jm_getLayout_0 (JR.lexicalField this 'f_blankGenericProfileActionJPanel)))
            (jm_setHorizontalGroup_1 l_layout (jm_addComponent_4 (jm_addGap_3 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) 0 395 (Short.jstatic_MAX_VALUE)) (jm_getGenericProfileActionJPanel_0 this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))
            (jm_setVerticalGroup_1 l_layout (jm_addComponent_4 (jm_addGap_3 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) 0 256 (Short.jstatic_MAX_VALUE)) (jm_getGenericProfileActionJPanel_0 this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Setting Configuration Profile Actions JPanel" this "genericProfileActionsJListValueChanged"))))))

    
(unless (fboundp 'jm_genericProfileActionsJListValueChanged_1) (cl-defgeneric jm_genericProfileActionsJListValueChanged_1 (this p1)))
(cl-defmethod jm_genericProfileActionsJListValueChanged_1 ((this GenericProfileActionsJPanel) l_evt)
  (let (l_profileActionNameString)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_profileActionNameString (jm_getSelectedValue_0 (JR.lexicalField this 'f_genericProfileActionsJList)))
            (jm_updateProfileActionUI_1 this l_profileActionNameString)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "genericProfileActionsJListValueChanged" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_okNewProfileActionJButtonActionPerformed_1) (cl-defgeneric jm_okNewProfileActionJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_okNewProfileActionJButtonActionPerformed_1 ((this GenericProfileActionsJPanel) l_evt)
  (let (l_newActionName)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_newActionName (jm_getText_0 (JR.lexicalField this 'f_newProfileActionJTextField)))
            (jm_add_1 (jm_getGenericProfileActions_0 this) l_newActionName)
            (jm_setModel_0 this)
            (jm_setSelectedValue_2 (JR.lexicalField this 'f_genericProfileActionsJList) l_newActionName t)
            (jm_setVisible_1 (JR.lexicalField this 'f_newProfileActionJDialog) nil)
            (jm_updateProfileActionUI_1 this l_newActionName)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "okNewProfileActionJButtonActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_deleteActionJButtonActionPerformed_1) (cl-defgeneric jm_deleteActionJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_deleteActionJButtonActionPerformed_1 ((this GenericProfileActionsJPanel) l_evt)
  (let (l_anyType l_nextSelectedValueString l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getSelectedValues_0 (JR.lexicalField this 'f_genericProfileActionsJList)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_anyType))
                    (cl-block jcontinue
                (setf l_nextSelectedValueString (aref l_anyType l_index))
                (jm_remove_1 (jm_getGenericProfileActions_0 this) l_nextSelectedValueString))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_selectFirstElement_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "deleteActionJButtonActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_selectFirstElement_0) (cl-defgeneric jm_selectFirstElement_0 (this)))
(cl-defmethod jm_selectFirstElement_0 ((this GenericProfileActionsJPanel))
  (let ()
    (cl-block jreturn
        (jm_setModel_0 this)
        (if (> (jm_getSize_0 (jm_getModel_0 (JR.lexicalField this 'f_genericProfileActionsJList))) 0)
            (progn
            (jm_setSelectedValue_2 (JR.lexicalField this 'f_genericProfileActionsJList) (jm_getElementAt_1 (jm_getModel_0 (JR.lexicalField this 'f_genericProfileActionsJList)) 0) t)
            (jm_updateProfileActionUI_1 this (jm_getElementAt_1 (jm_getModel_0 (JR.lexicalField this 'f_genericProfileActionsJList)) 0)))
            (progn
            (jm_removeAll_0 (JR.lexicalField this 'f_blankGenericProfileActionJPanel))
            (jm_repaint_0 (JR.lexicalField this 'f_blankGenericProfileActionJPanel)))))))

    
(unless (fboundp 'jm_getGenericProfileActionJPanel_0) (cl-defgeneric jm_getGenericProfileActionJPanel_0 (this)))
(cl-defmethod jm_getGenericProfileActionJPanel_0 ((this GenericProfileActionsJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_genericProfileActionJPanel)))))

    
(unless (fboundp 'jm_setGenericProfileActionJPanel_1) (cl-defgeneric jm_setGenericProfileActionJPanel_1 (this p1)))
(cl-defmethod jm_setGenericProfileActionJPanel_1 ((this GenericProfileActionsJPanel) l_genericProfileActionJPanel)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_genericProfileActionJPanel) l_genericProfileActionJPanel))))

    
(unless (fboundp 'jm_getGenericProfileActions_0) (cl-defgeneric jm_getGenericProfileActions_0 (this)))
(cl-defmethod jm_getGenericProfileActions_0 ((this GenericProfileActionsJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_genericProfileActions)))))

    
(unless (fboundp 'jm_setGenericProfileActions_1) (cl-defgeneric jm_setGenericProfileActions_1 (this p1)))
(cl-defmethod jm_setGenericProfileActions_1 ((this GenericProfileActionsJPanel) l_genericProfileActions)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_genericProfileActions) l_genericProfileActions))))

    
(unless (fboundp 'jm_newActionJButtonActionPerformed_1) (cl-defgeneric jm_newActionJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_newActionJButtonActionPerformed_1 ((this GenericProfileActionsJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setVisible_1 (JR.lexicalField this 'f_newProfileActionJDialog) t))))
(JR.inheritStatics "GenericProfileActionsJPanel" "JPanel")


(JR.classPackage "GenericProfileActionsJPanel" "org.allbinary.input.automation.module.generic.configuration.profile.actions")

(defclass JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_1 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_2 (ListSelectionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_valueChanged_1 ((this JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_2) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_3 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_3) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_4 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_4) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_5 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_5) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

